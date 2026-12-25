BeforeAll {
    . (Join-Path -Path $PSScriptRoot -ChildPath '../TestBootstrap.ps1')

    function Write-TestFontPackageFile {
        param(
            [Parameter(Mandatory = $true)]
            [string]$Content
        )

        $path = Join-Path -Path $TestDrive -ChildPath ([guid]::NewGuid().ToString('N'))
        [IO.File]::WriteAllText($path, $Content)
        [pscustomobject]@{
            Path = $path
            Hash = (Get-FileHash -LiteralPath $path -Algorithm SHA256).Hash
        }
    }
}

Describe 'Japanese font installers' {
    It 'selects both Japanese Noto Sans Mono weights' {
        Mock Install-WUUserFontPackage -ModuleName PSWinUtil {}
        Install-WUNotoSansMonoCjkJp
        Should -Invoke Install-WUUserFontPackage -ModuleName PSWinUtil -Times 1 -Exactly -ParameterFilter {
            $Archive -and ($FontFile -join ',') -eq 'NotoSansMonoCJKjp-Regular.otf,NotoSansMonoCJKjp-Bold.otf'
        }
    }

    It 'uses the Source Han Mono collection directly' {
        Mock Install-WUUserFontPackage -ModuleName PSWinUtil {}
        Install-WUSourceHanMono
        Should -Invoke Install-WUUserFontPackage -ModuleName PSWinUtil -Times 1 -Exactly -ParameterFilter {
            -not $Archive -and $FontFile[0] -eq 'SourceHanMono.ttc'
        }
    }

    It 'registers Noto Serif JP under its family name' {
        Mock Install-WUUserFontPackage -ModuleName PSWinUtil {}
        Install-WUNotoSerifJp
        Should -Invoke Install-WUUserFontPackage -ModuleName PSWinUtil -Times 1 -Exactly -ParameterFilter {
            -not $Archive -and $FontFile[0] -eq 'NotoSerifJP.ttf' -and $DisplayName['NotoSerifJP.ttf'] -eq 'Noto Serif JP'
        }
    }

    It 'installs no font when <Command> runs with WhatIf' -ForEach @(
        @{ Command = 'Install-WUNotoSansJp' }
        @{ Command = 'Install-WUNotoSansMonoCjkJp' }
        @{ Command = 'Install-WUNotoSerifJp' }
        @{ Command = 'Install-WUSourceHanMono' }
        @{ Command = 'Install-WUMonaspace' }
        @{ Command = 'Install-WUCica' }
        @{ Command = 'Install-WUUdevGothic' }
    ) {
        $script:InstalledFonts = [Collections.Generic.List[string]]::new()
        Mock Install-WUUserFontPackage -ModuleName PSWinUtil { $script:InstalledFonts.AddRange([string[]]$FontFile) }
        Mock Invoke-WUHttpFileDownload -ModuleName PSWinUtil { throw 'A font was downloaded.' }

        & $Command -WhatIf

        $script:InstalledFonts | Should -HaveCount 0
    }

    It 'selects the five Monaspace variable fonts' {
        Mock Install-WUUserFontPackage -ModuleName PSWinUtil {}
        Install-WUMonaspace
        Should -Invoke Install-WUUserFontPackage -ModuleName PSWinUtil -Times 1 -Exactly -ParameterFilter {
            $Archive -and ($FontFile -join ',') -eq 'Monaspace Neon Var.ttf,Monaspace Argon Var.ttf,Monaspace Xenon Var.ttf,Monaspace Radon Var.ttf,Monaspace Krypton Var.ttf'
        }
    }
}

# Every font installer downloads its archive first; the shared installation step is tested directly with local font files.
Describe 'Install-WUUserFontPackage' {
    BeforeEach {
        $script:OriginalLocalAppData = $env:LOCALAPPDATA
        $env:LOCALAPPDATA = Join-Path -Path $TestDrive -ChildPath ([guid]::NewGuid().ToString('N'))
        $script:FontDirectory = Join-Path -Path $env:LOCALAPPDATA -ChildPath 'Microsoft\Windows\Fonts'
        Mock Invoke-WUUserFontResource -ModuleName PSWinUtil { $true }
        Mock Set-WURegistryProperty -ModuleName PSWinUtil {}
        Mock Get-WURegistryProperty -ModuleName PSWinUtil {}
    }

    AfterEach {
        $env:LOCALAPPDATA = $script:OriginalLocalAppData
    }

    It 'loads the font into the session, registers its path, and notifies apps' {
        $package = Write-TestFontPackageFile -Content 'font'
        Mock Invoke-WUHttpFileDownload -ModuleName PSWinUtil -MockWith { [IO.File]::Copy($package.Path, $Path) }
        $installed = Join-Path -Path $script:FontDirectory -ChildPath 'PSWinUtil-Font-Test.ttf'

        InModuleScope -ModuleName PSWinUtil -Parameters @{ Hash = $package.Hash } {
            param($Hash)
            Install-WUUserFontPackage -Uri 'https://example.invalid/font' -Sha256 $Hash -FontFile 'PSWinUtil-Font-Test.ttf'
        }

        $installed | Should -Exist
        Should -Invoke Invoke-WUUserFontResource -ModuleName PSWinUtil -Times 1 -Exactly -ParameterFilter { $Action -eq 'Load' -and $Path -eq $installed }
        Should -Invoke Set-WURegistryProperty -ModuleName PSWinUtil -Times 1 -Exactly -ParameterFilter {
            $Name -eq 'PSWinUtil Font Test (TrueType)' -and $Value -eq $installed
        }
        Should -Invoke Invoke-WUUserFontResource -ModuleName PSWinUtil -Times 1 -Exactly -ParameterFilter { $Action -eq 'Broadcast' }
    }

    It 'uses a given display name for the registry entry' {
        $package = Write-TestFontPackageFile -Content 'font'
        Mock Invoke-WUHttpFileDownload -ModuleName PSWinUtil -MockWith { [IO.File]::Copy($package.Path, $Path) }

        InModuleScope -ModuleName PSWinUtil -Parameters @{ Hash = $package.Hash } {
            param($Hash)
            Install-WUUserFontPackage -Uri 'https://example.invalid/font' -Sha256 $Hash -FontFile 'NotoSansJP.ttf' -DisplayName @{ 'NotoSansJP.ttf' = 'Noto Sans JP' }
        }

        Should -Invoke Set-WURegistryProperty -ModuleName PSWinUtil -Times 1 -Exactly -ParameterFilter { $Name -eq 'Noto Sans JP (TrueType)' }
    }

    It 'unloads a loaded font before replacing its file' {
        New-Item -Path $script:FontDirectory -ItemType Directory -Force | Out-Null
        $installed = Join-Path -Path $script:FontDirectory -ChildPath 'PSWinUtil-Font-Test.ttf'
        [IO.File]::WriteAllText($installed, 'old font')
        $package = Write-TestFontPackageFile -Content 'new font'
        Mock Invoke-WUHttpFileDownload -ModuleName PSWinUtil -MockWith { [IO.File]::Copy($package.Path, $Path) }
        $script:FontEvents = [Collections.Generic.List[string]]::new()
        Mock Invoke-WUUserFontResource -ModuleName PSWinUtil {
            $script:FontEvents.Add("$Action " + [IO.File]::ReadAllText($installed))
            $true
        } -ParameterFilter { $Action -ne 'Broadcast' }

        InModuleScope -ModuleName PSWinUtil -Parameters @{ Hash = $package.Hash } {
            param($Hash)
            Install-WUUserFontPackage -Uri 'https://example.invalid/font' -Sha256 $Hash -FontFile 'PSWinUtil-Font-Test.ttf'
        }

        @($script:FontEvents) | Should -Be @('Unload old font', 'Load new font')
    }
}
