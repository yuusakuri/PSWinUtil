BeforeAll {
    . (Join-Path -Path $PSScriptRoot -ChildPath '../UnitTestBootstrap.ps1')
}

Describe 'Install-WUNotoSansJp' {
    BeforeEach {
        $script:OriginalLocalAppData = $env:LOCALAPPDATA
        $env:LOCALAPPDATA = Join-Path -Path $TestDrive -ChildPath ([guid]::NewGuid().ToString())
        $script:FontPath = Join-Path -Path $env:LOCALAPPDATA -ChildPath 'Microsoft\Windows\Fonts\NotoSansJP.ttf'

        Mock -CommandName Invoke-WUHttpFileDownload -ModuleName PSWinUtil -MockWith {
            [System.IO.Directory]::CreateDirectory((Split-Path -Path $Path -Parent)) | Out-Null
            [System.IO.File]::WriteAllText($Path, 'font data')
        }
        Mock -CommandName Get-FileHash -ModuleName PSWinUtil -MockWith {
            [pscustomobject]@{ Hash = 'c2f3b4d463500a2ddcd3849cded1fceeb9fd6d1c32e6cbecd568453ba50fc68f' }
        }
        Mock -CommandName Set-WURegistryProperty -ModuleName PSWinUtil -MockWith {}
    }

    AfterEach {
        $env:LOCALAPPDATA = $script:OriginalLocalAppData
    }

    It 'installs and registers the font and reuses it on subsequent calls' {
        Install-WUNotoSansJp
        Install-WUNotoSansJp

        $script:FontPath | Should -Exist
        Should -Invoke -CommandName Invoke-WUHttpFileDownload -ModuleName PSWinUtil -Exactly -Times 1
        Should -Invoke -CommandName Set-WURegistryProperty -ModuleName PSWinUtil -Exactly -Times 2 -ParameterFilter {
            $Path -eq 'Registry::HKEY_CURRENT_USER\Software\Microsoft\Windows NT\CurrentVersion\Fonts' -and
            $Name -eq 'Noto Sans JP (TrueType)' -and
            $Value -like '*NotoSansJP.ttf' -and
            $Type -eq 'String'
        }
    }

    It 'discards a download with a mismatched digest' {
        Mock -CommandName Get-FileHash -ModuleName PSWinUtil -MockWith { [pscustomobject]@{ Hash = 'invalid' } }

        { Install-WUNotoSansJp } | Should -Throw '*expected SHA-256 digest*'

        $script:FontPath | Should -Not -Exist
        @(Get-ChildItem -LiteralPath (Split-Path -Path $script:FontPath -Parent) -File) | Should -HaveCount 0
        Should -Invoke -CommandName Set-WURegistryProperty -ModuleName PSWinUtil -Exactly -Times 0
    }

    It 'skips the download and registration under WhatIf' {
        Install-WUNotoSansJp -WhatIf

        Should -Invoke -CommandName Invoke-WUHttpFileDownload -ModuleName PSWinUtil -Exactly -Times 0
        Should -Invoke -CommandName Set-WURegistryProperty -ModuleName PSWinUtil -Exactly -Times 0
    }
}
