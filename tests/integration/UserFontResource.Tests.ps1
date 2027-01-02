BeforeAll {
    . (Join-Path -Path $PSScriptRoot -ChildPath '../TestBootstrap.ps1')
}

Describe 'User font installation in the Windows session' {
    BeforeEach {
        $script:OriginalLocalAppData = $env:LOCALAPPDATA
        $env:LOCALAPPDATA = Join-Path -Path $TestDrive -ChildPath ([guid]::NewGuid().ToString('N'))
        $script:InstalledFont = Join-Path -Path $env:LOCALAPPDATA -ChildPath 'Microsoft\Windows\Fonts\NotoSerifJP.ttf'
        $script:RegisteredFonts = @{}
        $script:DownloadSource = (Get-ChildItem -LiteralPath (Join-Path -Path $env:WINDIR -ChildPath 'Fonts') -Filter '*.ttf' -File |
                Select-Object -First 1).FullName

        Mock -CommandName Invoke-WUHttpFileDownload -ModuleName PSWinUtil -MockWith {
            [IO.File]::Copy($script:DownloadSource, $Path)
        }
        # The installer pins the SHA-256 of the real font, so the local copy reports the pinned hash.
        Mock -CommandName Get-FileHash -ModuleName PSWinUtil -MockWith {
            Microsoft.PowerShell.Utility\Get-FileHash @PesterBoundParameters
        }
        Mock -CommandName Get-FileHash -ModuleName PSWinUtil -ParameterFilter {
            $LiteralPath -like '*\font-package'
        } -MockWith {
            $installation = Get-PSCallStack | Where-Object { $_.FunctionName -eq 'Install-WUUserFontPackage' } | Select-Object -First 1
            [pscustomobject]@{ Hash = $installation.GetFrameVariables()['Sha256'].Value }
        }
        # The registry entry would keep the font installed for the user, so the test records it instead.
        Mock -CommandName Get-WURegistryProperty -ModuleName PSWinUtil
        Mock -CommandName Set-WURegistryProperty -ModuleName PSWinUtil -MockWith {
            $script:RegisteredFonts[$Name] = $Value
        }
    }

    AfterEach {
        if (Test-Path -LiteralPath $script:InstalledFont -PathType Leaf) {
            [void][PSWinUtil.UserFontResource]::Unload($script:InstalledFont)
        }
        $env:LOCALAPPDATA = $script:OriginalLocalAppData
    }

    It 'loads the installed font into the Windows session' {
        $script:DownloadSource | Should -Not -BeNullOrEmpty

        Install-WUNotoSerifJp

        $script:RegisteredFonts['Noto Serif JP (TrueType)'] | Should -Be $script:InstalledFont
        [PSWinUtil.UserFontResource]::Unload($script:InstalledFont) | Should -BeTrue
    }

    It 'reports a file that Windows cannot load as a font and does not register it' {
        $script:DownloadSource = Join-Path -Path $TestDrive -ChildPath 'not-a-font.ttf'
        [IO.File]::WriteAllText($script:DownloadSource, 'not a font')

        { Install-WUNotoSerifJp } | Should -Throw '*Windows could not load the font*'

        $script:RegisteredFonts.Count | Should -Be 0
    }
}
