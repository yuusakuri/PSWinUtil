BeforeAll {
    . (Join-Path -Path $PSScriptRoot -ChildPath '../UnitTestBootstrap.ps1')
}

Describe 'Install-WUFlowLauncher' {
    BeforeEach {
        Mock -CommandName Install-WUWingetPackage -ModuleName PSWinUtil -MockWith {}
    }

    It 'delegates to the exact package ID' {
        Install-WUFlowLauncher

        Should -Invoke -CommandName Install-WUWingetPackage -ModuleName PSWinUtil -Exactly -Times 1 -ParameterFilter {
            $Id -eq 'Flow-Launcher.Flow-Launcher'
        }
    }

    It 'forwards WhatIf and Confirm to the installer' {
        Install-WUFlowLauncher -WhatIf -Confirm:$false

        Should -Invoke -CommandName Install-WUWingetPackage -ModuleName PSWinUtil -Exactly -Times 1 -ParameterFilter {
            $Id -eq 'Flow-Launcher.Flow-Launcher' -and $WhatIf -and -not $Confirm
        }
    }
}
