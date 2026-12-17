BeforeAll {
    . (Join-Path -Path $PSScriptRoot -ChildPath '../UnitTestBootstrap.ps1')
}

Describe 'Install-WUAndroidCli' {
    BeforeEach {
        Mock -CommandName Test-WUCommand -ModuleName PSWinUtil -MockWith { $false }
        Mock -CommandName Install-WUWingetPackage -ModuleName PSWinUtil
        Mock -CommandName Update-WUProcessEnvironment -ModuleName PSWinUtil
        Mock -CommandName Assert-WUCommand -ModuleName PSWinUtil
    }

    It 'installs and verifies the CLI when it is missing' {
        Install-WUAndroidCli -Confirm:$false
        Should -Invoke Install-WUWingetPackage -ModuleName PSWinUtil -Times 1 -Exactly -ParameterFilter { $Id -eq 'Google.AndroidCLI' }
        Should -Invoke Update-WUProcessEnvironment -ModuleName PSWinUtil -Times 1 -Exactly
        Should -Invoke Assert-WUCommand -ModuleName PSWinUtil -Times 1 -Exactly -ParameterFilter { $Name -eq 'android.exe' }
    }

    It 'leaves an available CLI unchanged' {
        Mock -CommandName Test-WUCommand -ModuleName PSWinUtil -MockWith { $true }
        Install-WUAndroidCli
        Should -Invoke Install-WUWingetPackage -ModuleName PSWinUtil -Times 0 -Exactly
    }

    It 'does not install when WhatIf is specified' {
        Install-WUAndroidCli -WhatIf
        Should -Invoke Install-WUWingetPackage -ModuleName PSWinUtil -Times 0 -Exactly
        Should -Invoke Update-WUProcessEnvironment -ModuleName PSWinUtil -Times 0 -Exactly
    }
}
