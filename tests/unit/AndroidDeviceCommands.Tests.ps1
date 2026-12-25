BeforeAll {
    . (Join-Path -Path $PSScriptRoot -ChildPath '../TestBootstrap.ps1')
}

# Hosted runners cannot boot an Android emulator, so a fake ADB keeps the server state, the connected devices, and the
# files and logs on each device. The tests read that state back after each command.
Describe 'Android device commands' {
    BeforeEach {
        $script:Adb = @{
            ServerRunning = $false
            ServerStarts = 0
            Devices = @(
                [pscustomobject]@{ Serial = 'emulator-5554'; State = 'device' }
                [pscustomobject]@{ Serial = 'R58M12345'; State = 'unauthorized' }
            )
            Files = @{}
            Logs = @{ 'emulator-5554' = @('boot completed') }
            Reboots = @{}
        }
        Mock Get-WUConnectedAndroidDevice -ModuleName PSWinUtil { $script:Adb.Devices }
        Mock Invoke-WUAdbCommand -ModuleName PSWinUtil {
            $target = if ($PesterBoundParameters['Serial']) { $PesterBoundParameters['Serial'] } elseif ($env:ANDROID_SERIAL) { $env:ANDROID_SERIAL } else { 'emulator-5554' }
            switch ($ArgumentList[0]) {
                'start-server' { $script:Adb.ServerRunning = $true; $script:Adb.ServerStarts++ }
                'kill-server' { $script:Adb.ServerRunning = $false }
                'push' { $script:Adb.Files["$target`:$($ArgumentList[2])"] = [IO.File]::ReadAllText($ArgumentList[1]) }
                'pull' { [IO.File]::WriteAllText($ArgumentList[2], $script:Adb.Files["$target`:$($ArgumentList[1])"]) }
                'logcat' { if ($ArgumentList[1] -eq '-c') { $script:Adb.Logs[$target] = @() } }
                'reboot' { $script:Adb.Reboots[$target] = 1 + [int]$script:Adb.Reboots[$target] }
            }
        }
        $script:SavedSerial = $env:ANDROID_SERIAL
        $env:ANDROID_SERIAL = $null
    }

    AfterEach {
        $env:ANDROID_SERIAL = $script:SavedSerial
    }

    It 'starts, stops, and restarts the ADB server' {
        Start-WUAndroidAdbServer
        $script:Adb.ServerRunning | Should -BeTrue

        Stop-WUAndroidAdbServer
        $script:Adb.ServerRunning | Should -BeFalse

        Restart-WUAndroidAdbServer
        $script:Adb.ServerRunning | Should -BeTrue
        $script:Adb.ServerStarts | Should -Be 2
    }

    It 'copies a file to a device and back' {
        $source = Join-Path -Path $TestDrive -ChildPath 'local file.txt'
        [IO.File]::WriteAllText($source, 'payload')
        $copy = Join-Path -Path $TestDrive -ChildPath 'copied back.txt'

        Copy-WUAndroidFileToDevice -LiteralPath $source -DevicePath '/sdcard/Download/file.txt' -Serial 'emulator-5554'
        Copy-WUAndroidFileFromDevice -DevicePath '/sdcard/Download/file.txt' -LiteralPath $copy -Serial 'emulator-5554'

        [IO.File]::ReadAllText($copy) | Should -BeExactly 'payload'
    }

    It 'refuses to push a missing file' {
        { Copy-WUAndroidFileToDevice -LiteralPath (Join-Path -Path $TestDrive -ChildPath 'missing.txt') -DevicePath '/sdcard/x' } | Should -Throw
        $script:Adb.Files.Count | Should -Be 0
    }

    It 'clears the log and restarts the selected device' {
        Clear-WUAndroidLog -Serial 'emulator-5554'
        Restart-WUAndroidDevice -Serial 'emulator-5554'

        $script:Adb.Logs['emulator-5554'] | Should -HaveCount 0
        $script:Adb.Reboots['emulator-5554'] | Should -Be 1
    }

    It 'selects a ready device as the default for this process' {
        Set-WUAndroidDefaultDevice -Serial 'emulator-5554'

        $env:ANDROID_SERIAL | Should -BeExactly 'emulator-5554'
    }

    It 'refuses a default device that is <Case>' -ForEach @(
        @{ Case = 'not authorized'; Serial = 'R58M12345' }
        @{ Case = 'not connected'; Serial = 'emulator-5556' }
        @{ Case = 'named with different letter case'; Serial = 'EMULATOR-5554' }
    ) {
        { Set-WUAndroidDefaultDevice -Serial $Serial } | Should -Throw '*not ready*'
        $env:ANDROID_SERIAL | Should -BeNullOrEmpty
    }

    It 'changes nothing with WhatIf' {
        $source = Join-Path -Path $TestDrive -ChildPath 'preview.txt'
        [IO.File]::WriteAllText($source, 'preview')

        Start-WUAndroidAdbServer -WhatIf
        Restart-WUAndroidAdbServer -WhatIf
        Copy-WUAndroidFileToDevice -LiteralPath $source -DevicePath '/sdcard/preview.txt' -WhatIf
        Copy-WUAndroidFileFromDevice -DevicePath '/sdcard/preview.txt' -LiteralPath (Join-Path -Path $TestDrive -ChildPath 'pulled.txt') -WhatIf
        Clear-WUAndroidLog -WhatIf
        Restart-WUAndroidDevice -WhatIf
        Set-WUAndroidDefaultDevice -Serial 'emulator-5554' -WhatIf

        $script:Adb.ServerStarts | Should -Be 0
        $script:Adb.Files.Count | Should -Be 0
        Join-Path -Path $TestDrive -ChildPath 'pulled.txt' | Should -Not -Exist
        $script:Adb.Logs['emulator-5554'] | Should -HaveCount 1
        $script:Adb.Reboots.Count | Should -Be 0
        $env:ANDROID_SERIAL | Should -BeNullOrEmpty
    }

    Context 'Wait-WUAndroidDevice' {
        BeforeEach {
            Mock Start-Sleep -ModuleName PSWinUtil
        }

        It 'returns the first ready device, or the requested one' {
            (Wait-WUAndroidDevice).Serial | Should -BeExactly 'emulator-5554'
            $script:Adb.Devices += [pscustomobject]@{ Serial = 'emulator-5556'; State = 'device' }
            (Wait-WUAndroidDevice -Serial 'emulator-5556').Serial | Should -BeExactly 'emulator-5556'
            $env:ANDROID_SERIAL = 'emulator-5556'
            (Wait-WUAndroidDevice).Serial | Should -BeExactly 'emulator-5556'
        }

        It 'gives up after the timeout when the device never becomes ready' {
            { Wait-WUAndroidDevice -Serial 'R58M12345' -TimeoutSeconds 1 } | Should -Throw '*within 1 seconds*'
        }

        It 'rejects a timeout of <TimeoutSeconds> seconds' -ForEach @(
            @{ TimeoutSeconds = 0 }
            @{ TimeoutSeconds = 86401 }
        ) {
            { Wait-WUAndroidDevice -TimeoutSeconds $TimeoutSeconds } | Should -Throw
        }
    }
}

Describe 'Install-WUAndroidSdkPlatform' {
    BeforeEach {
        $script:SavedAndroidHome = $env:ANDROID_HOME
        $env:ANDROID_HOME = Join-Path -Path $TestDrive -ChildPath "sdk $([guid]::NewGuid())"
        # A fake Android CLI that records each package it installs and whether it reinstalled it.
        $script:Installed = [Collections.Generic.List[string]]::new()
        Mock Invoke-WUNativeCommand -ModuleName PSWinUtil -ParameterFilter { $Command -eq 'android.exe' } {
            $entry = $ArgumentList[3]
            if ($ArgumentList -contains '--force') { $entry += ' (forced)' }
            $script:Installed.Add($entry)
        }
    }

    AfterEach {
        $env:ANDROID_HOME = $script:SavedAndroidHome
    }

    It 'installs <Expected> when the platform is <State> and a package version is <Requested>' -ForEach @(
        @{ State = 'missing'; Requested = 'not given'; PackageVersion = $null; Expected = 'platforms/android-36' }
        @{ State = 'missing'; Requested = 'given'; PackageVersion = '36.1.0'; Expected = 'platforms/android-36@36.1.0 (forced)' }
        @{ State = 'installed'; Requested = 'not given'; PackageVersion = $null; Expected = $null }
        @{ State = 'installed'; Requested = 'given'; PackageVersion = '36.1.0'; Expected = 'platforms/android-36@36.1.0 (forced)' }
    ) {
        if ($State -eq 'installed') {
            $platform = Join-Path -Path $env:ANDROID_HOME -ChildPath 'platforms/android-36'
            New-Item -Path $platform -ItemType Directory -Force | Out-Null
            [IO.File]::WriteAllText((Join-Path -Path $platform -ChildPath 'android.jar'), 'jar')
        }
        $parameters = @{ ApiVersion = '36' }
        if ($PackageVersion) { $parameters.PackageVersion = $PackageVersion }

        Install-WUAndroidSdkPlatform @parameters

        @($script:Installed) | Should -Be @($Expected | Where-Object { $_ })
    }

    It 'installs nothing with WhatIf' {
        Install-WUAndroidSdkPlatform -ApiVersion '36' -WhatIf

        $script:Installed | Should -HaveCount 0
    }
}
