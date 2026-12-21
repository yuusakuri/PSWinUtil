BeforeAll {
    Import-Module (Join-Path -Path $PSScriptRoot -ChildPath '../../output/PSWinUtil/PSWinUtil.psd1') -Force
}

Describe 'Windows configuration commands' {
    It 'only changes the requested power source' {
        Mock Invoke-WUNativeCommand -ModuleName PSWinUtil {}
        Disable-WUSleep -PowerSource Battery
        Should -Invoke Invoke-WUNativeCommand -ModuleName PSWinUtil -Times 1 -Exactly -ParameterFilter {
            $Command -eq 'powercfg.exe' -and ($ArgumentList -join ' ') -eq '/change standby-timeout-dc 0'
        }
    }

    It 'uses notification before download when automatic updates are disabled' {
        Mock Set-WURegistryProperty -ModuleName PSWinUtil {}
        Disable-WUAutomaticUpdate
        Should -Invoke Set-WURegistryProperty -ModuleName PSWinUtil -Times 1 -Exactly -ParameterFilter {
            $Name -eq 'AUOptions' -and $Value -eq 2 -and $Type -eq 'DWord'
        }
    }

    It 'does not update the machine policy when WhatIf is set' {
        Mock Set-WURegistryProperty -ModuleName PSWinUtil {}
        Enable-WUAutomaticLock -Seconds 300 -WhatIf
        Should -Invoke Set-WURegistryProperty -ModuleName PSWinUtil -Times 0 -Exactly
    }

    It 'does not remove a JFrog profile when WhatIf is set' {
        Mock Invoke-WUNativeCommand -ModuleName PSWinUtil {}
        Remove-WUJfrogConfig -ServerId 'dev' -WhatIf
        Should -Invoke Invoke-WUNativeCommand -ModuleName PSWinUtil -Times 0 -Exactly
    }
}
