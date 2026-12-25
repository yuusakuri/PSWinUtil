BeforeAll {
    . (Join-Path -Path $PSScriptRoot -ChildPath '../UnitTestBootstrap.ps1')
}

Describe 'Install-WUNotoSansJp' {
    BeforeEach {
        Mock -CommandName Install-WUUserFontPackage -ModuleName PSWinUtil -MockWith {}
    }

    It 'installs the pinned font under the registry name of earlier versions' {
        Install-WUNotoSansJp

        Should -Invoke -CommandName Install-WUUserFontPackage -ModuleName PSWinUtil -Exactly -Times 1 -ParameterFilter {
            ([uri]$Uri).AbsoluteUri -like 'https://raw.githubusercontent.com/google/fonts/*/ofl/notosansjp/NotoSansJP%5Bwght%5D.ttf' -and
            $Sha256 -eq 'c2f3b4d463500a2ddcd3849cded1fceeb9fd6d1c32e6cbecd568453ba50fc68f' -and
            -not $Archive -and
            ($FontFile -join ',') -eq 'NotoSansJP.ttf' -and
            $DisplayName['NotoSansJP.ttf'] -eq 'Noto Sans JP'
        }
    }

    It 'skips the installation under WhatIf' {
        Install-WUNotoSansJp -WhatIf

        Should -Invoke -CommandName Install-WUUserFontPackage -ModuleName PSWinUtil -Exactly -Times 0
    }
}
