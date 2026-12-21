BeforeAll {
    Import-Module (Join-Path -Path $PSScriptRoot -ChildPath '../../output/PSWinUtil/PSWinUtil.psd1') -Force
}

Describe 'Android device operations' {
    It 'returns the first ready device without changing hardware profile behavior' {
        Mock Invoke-WUNativeCommand -ModuleName PSWinUtil {
            $devices = @('List of devices attached', 'usb1 unauthorized usb:1', 'emulator-5554 device product:pixel', 'usb2 device usb:2')
            [PSWinUtil.NativeCommandResult]::new($true, 0, ($devices -join [Environment]::NewLine), '')
        }
        (Get-WUAndroidDevice -First).Serial | Should -Be 'emulator-5554'
        @(Get-WUAndroidDevice -Connected).Count | Should -Be 3
    }

    It 'targets the specified device for log retrieval' {
        Mock Invoke-WUNativeCommand -ModuleName PSWinUtil {
            [PSWinUtil.NativeCommandResult]::new($true, 0, 'sample entry', '')
        }
        Get-WUAndroidLog -Serial 'emulator-5554' | Should -Be 'sample entry'
        Should -Invoke Invoke-WUNativeCommand -ModuleName PSWinUtil -Times 1 -Exactly -ParameterFilter {
            $Command -eq 'adb.exe' -and ($ArgumentList -join ' ') -eq '-s emulator-5554 logcat -d'
        }
    }

    It 'does not stop an emulator under WhatIf' {
        Mock Invoke-WUNativeCommand -ModuleName PSWinUtil {}
        Stop-WUAndroidEmulator -Serial 'emulator-5554' -WhatIf
        Should -Invoke Invoke-WUNativeCommand -ModuleName PSWinUtil -Times 0 -Exactly
    }
}
