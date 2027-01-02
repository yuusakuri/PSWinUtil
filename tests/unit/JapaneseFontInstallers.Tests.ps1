BeforeAll {
    . (Join-Path -Path $PSScriptRoot -ChildPath '../TestBootstrap.ps1')

    Add-Type -AssemblyName 'System.IO.Compression.FileSystem' -ErrorAction Stop
}

Describe 'User font installers' {
    BeforeEach {
        $script:OriginalLocalAppData = $env:LOCALAPPDATA
        $env:LOCALAPPDATA = Join-Path -Path $TestDrive -ChildPath ([guid]::NewGuid().ToString('N'))
        $script:FontDirectory = Join-Path -Path $env:LOCALAPPDATA -ChildPath 'Microsoft\Windows\Fonts'
        $script:DownloadedContent = 'new font'
        $script:ArchiveEntries = @()
        $script:DownloadHashMatches = $true
        $script:RegisteredFonts = [ordered]@{}
        $script:FontEvents = [System.Collections.Generic.List[string]]::new()

        Mock -CommandName Invoke-WUHttpFileDownload -ModuleName PSWinUtil -MockWith {
            if ($script:ArchiveEntries.Count -eq 0) {
                [IO.File]::WriteAllText($Path, $script:DownloadedContent)
                return
            }

            $archive = [IO.Compression.ZipFile]::Open($Path, [IO.Compression.ZipArchiveMode]::Create)
            try {
                foreach ($entryName in $script:ArchiveEntries) {
                    $writer = [IO.StreamWriter]::new($archive.CreateEntry("fonts/$entryName").Open())
                    try {
                        $writer.Write("font $entryName")
                    } finally {
                        $writer.Dispose()
                    }
                }
            } finally {
                $archive.Dispose()
            }
        }
        # Each installer pins the SHA-256 of the real font, so the fake download reports the pinned hash unless the test asks for a mismatch.
        Mock -CommandName Get-FileHash -ModuleName PSWinUtil -MockWith {
            Microsoft.PowerShell.Utility\Get-FileHash @PesterBoundParameters
        }
        Mock -CommandName Get-FileHash -ModuleName PSWinUtil -ParameterFilter {
            $LiteralPath -like '*\font-package'
        } -MockWith {
            $installation = Get-PSCallStack | Where-Object { $_.FunctionName -eq 'Install-WUUserFontPackage' } | Select-Object -First 1
            $hash = '0000000000000000000000000000000000000000000000000000000000000000'
            if ($script:DownloadHashMatches) {
                $hash = $installation.GetFrameVariables()['Sha256'].Value
            }
            [pscustomobject]@{ Hash = $hash }
        }
        Mock -CommandName Get-WURegistryProperty -ModuleName PSWinUtil
        Mock -CommandName Set-WURegistryProperty -ModuleName PSWinUtil -MockWith {
            $script:RegisteredFonts[$Name] = $Value
        }
        # Loading a font and notifying apps changes the Windows session, so the unit tests record these steps instead.
        Mock -CommandName Invoke-WUUserFontResource -ModuleName PSWinUtil -MockWith {
            $content = ''
            if ($PesterBoundParameters.ContainsKey('Path') -and (Test-Path -LiteralPath $Path -PathType Leaf)) {
                $content = ' ' + [IO.File]::ReadAllText($Path)
            }
            $script:FontEvents.Add("$Action$content")
            $true
        }
    }

    AfterEach {
        $env:LOCALAPPDATA = $script:OriginalLocalAppData
    }

    It 'installs <Command> under the registry names <Registry>' -ForEach @(
        @{ Command = 'Install-WUNotoSansJp'; Files = @('NotoSansJP.ttf'); Registry = @('Noto Sans JP (TrueType)'); Archive = $false }
        @{ Command = 'Install-WUNotoSerifJp'; Files = @('NotoSerifJP.ttf'); Registry = @('Noto Serif JP (TrueType)'); Archive = $false }
        @{ Command = 'Install-WUSourceHanMono'; Files = @('SourceHanMono.ttc'); Registry = @('SourceHanMono (TrueType)'); Archive = $false }
        @{
            Command = 'Install-WUNotoSansMonoCjkJp'
            Files = @('NotoSansMonoCJKjp-Regular.otf', 'NotoSansMonoCJKjp-Bold.otf')
            Registry = @('NotoSansMonoCJKjp Regular (OpenType)', 'NotoSansMonoCJKjp Bold (OpenType)')
            Archive = $true
        }
        @{
            Command = 'Install-WUMonaspace'
            Files = @('Monaspace Neon Var.ttf', 'Monaspace Argon Var.ttf', 'Monaspace Xenon Var.ttf', 'Monaspace Radon Var.ttf', 'Monaspace Krypton Var.ttf')
            Registry = @('Monaspace Neon Var (TrueType)', 'Monaspace Argon Var (TrueType)', 'Monaspace Xenon Var (TrueType)', 'Monaspace Radon Var (TrueType)', 'Monaspace Krypton Var (TrueType)')
            Archive = $true
        }
        @{
            Command = 'Install-WUCica'
            Files = @('Cica-Regular.ttf', 'Cica-Bold.ttf', 'Cica-RegularItalic.ttf', 'Cica-BoldItalic.ttf')
            Registry = @('Cica Regular (TrueType)', 'Cica Bold (TrueType)', 'Cica RegularItalic (TrueType)', 'Cica BoldItalic (TrueType)')
            Archive = $true
        }
        @{
            Command = 'Install-WUUdevGothic'
            Files = @('UDEVGothic-Regular.ttf', 'UDEVGothic-Bold.ttf', 'UDEVGothic-Italic.ttf', 'UDEVGothic-BoldItalic.ttf')
            Registry = @('UDEVGothic Regular (TrueType)', 'UDEVGothic Bold (TrueType)', 'UDEVGothic Italic (TrueType)', 'UDEVGothic BoldItalic (TrueType)')
            Archive = $true
        }
    ) {
        if ($Archive) {
            $script:ArchiveEntries = @('LICENSE.txt') + $Files
        }
        $installedPaths = @($Files | ForEach-Object { Join-Path -Path $script:FontDirectory -ChildPath $_ })

        & $Command

        foreach ($installedPath in $installedPaths) {
            $installedPath | Should -Exist
        }
        @($script:RegisteredFonts.Keys) | Should -Be $Registry
        @($script:RegisteredFonts.Values) | Should -Be $installedPaths
        @($script:FontEvents | Where-Object { $_ -like 'Load *' }) | Should -HaveCount $Files.Count
        @($script:FontEvents | Select-Object -Last 1) | Should -Be 'Broadcast'
        Test-Path -LiteralPath (Join-Path -Path $script:FontDirectory -ChildPath 'LICENSE.txt') | Should -BeFalse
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
        & $Command -WhatIf

        Should -Invoke -CommandName Invoke-WUHttpFileDownload -ModuleName PSWinUtil -Times 0 -Exactly
        Test-Path -LiteralPath $script:FontDirectory | Should -BeFalse
        $script:RegisteredFonts.Count | Should -Be 0
    }

    It 'rejects a download that fails SHA-256 verification without installing a font' {
        $script:DownloadHashMatches = $false

        { Install-WUNotoSerifJp } | Should -Throw '*failed SHA-256 verification*'

        Test-Path -LiteralPath (Join-Path -Path $script:FontDirectory -ChildPath 'NotoSerifJP.ttf') | Should -BeFalse
        $script:RegisteredFonts.Count | Should -Be 0
        $script:FontEvents | Should -HaveCount 0
    }

    It 'rejects an archive that lacks an expected font without installing any font' {
        $script:ArchiveEntries = @('Cica-Regular.ttf', 'Cica-Bold.ttf', 'Cica-RegularItalic.ttf')

        { Install-WUCica } | Should -Throw '*not found exactly once: Cica-BoldItalic.ttf*'

        Test-Path -LiteralPath $script:FontDirectory | Should -BeFalse
        $script:RegisteredFonts.Count | Should -Be 0
    }

    It 'unloads a loaded font before replacing its file' {
        New-Item -Path $script:FontDirectory -ItemType Directory -Force | Out-Null
        [IO.File]::WriteAllText((Join-Path -Path $script:FontDirectory -ChildPath 'NotoSerifJP.ttf'), 'old font')

        Install-WUNotoSerifJp

        @($script:FontEvents) | Should -Be @('Unload old font', 'Load new font', 'Broadcast')
    }

    It 'leaves an unchanged font that is already registered as it is' {
        $script:InstalledPath = Join-Path -Path $script:FontDirectory -ChildPath 'NotoSerifJP.ttf'
        New-Item -Path $script:FontDirectory -ItemType Directory -Force | Out-Null
        [IO.File]::WriteAllText($script:InstalledPath, 'new font')
        Mock -CommandName Get-WURegistryProperty -ModuleName PSWinUtil -MockWith {
            [pscustomobject]@{ Value = $script:InstalledPath }
        }

        Install-WUNotoSerifJp

        $script:FontEvents | Should -HaveCount 0
        $script:RegisteredFonts.Count | Should -Be 0
    }
}
