BeforeAll {
    Import-Module (Join-Path -Path $PSScriptRoot -ChildPath '../../output/PSWinUtil/PSWinUtil.psd1') -Force
}

Describe 'Windows Update commands' {
    It 'reports a pending feature update' {
        Mock Get-WUAvailableWindowsUpdate -ModuleName PSWinUtil { [pscustomobject]@{ Title = 'Windows 11' } }
        Test-WUNewWindowsFeatureUpdate | Should -BeTrue
        Should -Invoke Get-WUAvailableWindowsUpdate -ModuleName PSWinUtil -Times 1 -Exactly -ParameterFilter { $UpdateType -eq 'FeatureUpdate' }
    }

    It 'does not search or install updates under WhatIf' {
        Mock Get-WUAvailableWindowsUpdate -ModuleName PSWinUtil {}
        Install-WUWindowsUpdate -WhatIf
        Should -Invoke Get-WUAvailableWindowsUpdate -ModuleName PSWinUtil -Times 0 -Exactly
    }
}
