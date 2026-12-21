BeforeAll {
    . (Join-Path -Path $PSScriptRoot -ChildPath '../UnitTestBootstrap.ps1')
}

Describe 'Install-WUNeeView' {
    BeforeEach {
        Mock -CommandName Install-WUWingetPackage -ModuleName PSWinUtil -MockWith {}
    }

    It 'delegates to the exact package ID' {
        Install-WUNeeView

        Should -Invoke -CommandName Install-WUWingetPackage -ModuleName PSWinUtil -Exactly -Times 1 -ParameterFilter {
            $Id -eq 'neelabo.NeeView'
        }
    }

    It 'forwards WhatIf and Confirm to the installer' {
        Install-WUNeeView -WhatIf -Confirm:$false

        Should -Invoke -CommandName Install-WUWingetPackage -ModuleName PSWinUtil -Exactly -Times 1 -ParameterFilter {
            $Id -eq 'neelabo.NeeView' -and $WhatIf -and -not $Confirm
        }
    }
}
