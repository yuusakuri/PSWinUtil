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

    It 'waits for a device path with <Selection> selection' -ForEach @(
        @{ Selection = 'automatic'; Parameters = @{} }
        @{ Selection = 'explicit'; Parameters = @{ Serial = 'emulator-5554' } }
    ) {
        Mock Invoke-WUNativeCommand -ModuleName PSWinUtil {
            $output = @('List of devices attached', 'emulator-5554 device product:pixel') -join [Environment]::NewLine
            [PSWinUtil.NativeCommandResult]::new($true, 0, $output, '')
        }
        $originalSerial = $env:ANDROID_SERIAL
        $env:ANDROID_SERIAL = $null
        try {
            Wait-WUAndroidDevicePath -DevicePath '/sdcard/file with spaces.txt' -TimeoutSeconds 1 @Parameters
        } finally {
            $env:ANDROID_SERIAL = $originalSerial
        }

        Should -Invoke Invoke-WUNativeCommand -ModuleName PSWinUtil -Times 1 -Exactly -ParameterFilter {
            $Command -eq 'adb.exe' -and ($ArgumentList -join ' ') -eq "-s emulator-5554 shell test -e '/sdcard/file with spaces.txt'"
        }
    }

    It 'does not stop an emulator under WhatIf' {
        Mock Invoke-WUNativeCommand -ModuleName PSWinUtil {}
        Stop-WUAndroidEmulator -Serial 'emulator-5554' -WhatIf
        Should -Invoke Invoke-WUNativeCommand -ModuleName PSWinUtil -Times 0 -Exactly
    }
}
