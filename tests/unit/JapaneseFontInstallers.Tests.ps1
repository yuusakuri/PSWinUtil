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

    It 'uses the Source Han Mono collection directly' {
        Mock Install-WUUserFontPackage -ModuleName PSWinUtil {}
        Install-WUSourceHanMono
        Should -Invoke Install-WUUserFontPackage -ModuleName PSWinUtil -Times 1 -Exactly -ParameterFilter {
            -not $Archive -and $FontFile[0] -eq 'SourceHanMono.ttc'
        }
    }
}
