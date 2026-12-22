BeforeAll {
    Import-Module (Join-Path -Path $PSScriptRoot -ChildPath '../../output/PSWinUtil/PSWinUtil.psd1') -Force
}

Describe 'Japanese font installers' {
    It 'selects both Japanese Noto Sans Mono weights' {
        Mock Install-WUUserFontPackage -ModuleName PSWinUtil {}
        Install-WUNotoSansMonoCjkJp
        Should -Invoke Install-WUUserFontPackage -ModuleName PSWinUtil -Times 1 -Exactly -ParameterFilter {
            $Archive -and ($FontFile -join ',') -eq 'NotoSansMonoCJKjp-Regular.otf,NotoSansMonoCJKjp-Bold.otf'
        }
    }

    It 'loads a valid font into the Windows session and registers its path' {
        $fontDirectory = Join-Path $env:WINDIR 'Fonts'
        $script:FixtureFont = Get-ChildItem -LiteralPath $fontDirectory -Filter '*.ttf' -File | Select-Object -First 1
        $script:FixtureFont | Should -Not -BeNullOrEmpty
        $fontName = 'PSWinUtil-Font-Test.ttf'
        $installed = Join-Path $TestDrive "Microsoft\Windows\Fonts\$fontName"
        $hash = (Get-FileHash -LiteralPath $script:FixtureFont.FullName -Algorithm SHA256).Hash
        Mock Invoke-WUHttpFileDownload -ModuleName PSWinUtil {
            [IO.File]::Copy($script:FixtureFont.FullName, $Path)
        }
        Mock Set-WURegistryProperty -ModuleName PSWinUtil {}
        Mock Get-WURegistryProperty -ModuleName PSWinUtil {}
        $originalLocalAppData = $env:LOCALAPPDATA
        $env:LOCALAPPDATA = $TestDrive
        try {
            InModuleScope -ModuleName PSWinUtil -Parameters @{ Hash = $hash; FontName = $fontName } {
                param($Hash, $FontName)
                Install-WUUserFontPackage -Uri 'https://example.invalid/font' -Sha256 $Hash -FontFile $FontName
            }
            $installed | Should -Exist
            Should -Invoke Set-WURegistryProperty -ModuleName PSWinUtil -Times 1 -Exactly -ParameterFilter {
                $Name -eq 'PSWinUtil Font Test (TrueType)' -and $Value -eq $installed
            }
        } finally {
            $env:LOCALAPPDATA = $originalLocalAppData
            if ([IO.File]::Exists($installed)) {
                [PSWinUtil.UserFontResource]::Unload($installed) | Out-Null
                [PSWinUtil.UserFontResource]::Broadcast() | Out-Null
            }
        }
    }

    It 'uses the Source Han Mono collection directly' {
        Mock Install-WUUserFontPackage -ModuleName PSWinUtil {}
        Install-WUSourceHanMono
        Should -Invoke Install-WUUserFontPackage -ModuleName PSWinUtil -Times 1 -Exactly -ParameterFilter {
            -not $Archive -and $FontFile[0] -eq 'SourceHanMono.ttc'
        }
    }
}
