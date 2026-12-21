BeforeAll {
    . (Join-Path -Path $PSScriptRoot -ChildPath '../UnitTestBootstrap.ps1')
}

Describe 'Install-WUAndroidCli' {
    BeforeEach {
        $script:AndroidCliAvailable = $false
        Mock -CommandName Test-WUCommand -ModuleName PSWinUtil -MockWith { $false }
        Mock -CommandName Install-WUWingetPackage -ModuleName PSWinUtil
        Mock -CommandName Update-WUProcessEnvironment -ModuleName PSWinUtil
    }

    It 'installs and verifies the CLI when it is missing' {
        Mock -CommandName Update-WUProcessEnvironment -ModuleName PSWinUtil -MockWith {
            $script:AndroidCliAvailable = $true
        }
        Mock -CommandName Test-WUCommand -ModuleName PSWinUtil -MockWith {
            $script:AndroidCliAvailable
        } -ParameterFilter { $Name -eq 'android.exe' }

        Install-WUAndroidCli -Confirm:$false
        Install-WUAndroidCli -Confirm:$false
        Should -Invoke Install-WUWingetPackage -ModuleName PSWinUtil -Times 1 -Exactly -ParameterFilter { $Id -eq 'Google.AndroidCLI' }
        Should -Invoke Update-WUProcessEnvironment -ModuleName PSWinUtil -Times 1 -Exactly
    }

    It 'reports when the CLI remains unavailable after refreshing the environment' {
        { Install-WUAndroidCli -Confirm:$false } | Should -Throw "*'android.exe' is not available*"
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
