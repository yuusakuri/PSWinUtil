BeforeAll {
    . (Join-Path -Path $PSScriptRoot -ChildPath '../TestBootstrap.ps1')
}

# These commands change the signed-in user's input devices, machine policies, and power plan. Fakes stand in for the
# system parameter store, the registry, and powercfg, so the tests can read back what each command stored.
Describe 'Windows preference settings' {
    BeforeEach {
        $script:SystemParameters = @{}
        $script:Registry = @{}
        $script:PowerSettings = @{}
        Mock Set-WUSystemParameter -ModuleName PSWinUtil { $script:SystemParameters[[int]$Action] = [int]$Value }
        Mock Set-WURegistryProperty -ModuleName PSWinUtil { $script:Registry["$Path\$Name"] = $Value }
        Mock Invoke-WUNativeCommand -ModuleName PSWinUtil -ParameterFilter { $Command -eq 'powercfg.exe' } {
            $script:PowerSettings[$ArgumentList[1]] = [int]$ArgumentList[2]
        }
    }

    Context 'Set-WUKeyboardRepeat' {
        It 'stores delay <Delay> and speed <Speed>' -ForEach @(
            @{ Delay = 0; Speed = 0 }
            @{ Delay = 3; Speed = 31 }
        ) {
            Set-WUKeyboardRepeat -Delay $Delay -Speed $Speed

            # SPI_SETKEYBOARDDELAY is 0x17 and SPI_SETKEYBOARDSPEED is 0x0B.
            $script:SystemParameters[0x17] | Should -Be $Delay
            $script:SystemParameters[0x0B] | Should -Be $Speed
        }

        It 'rejects delay <Delay> and speed <Speed>' -ForEach @(
            @{ Delay = 4; Speed = 0 }
            @{ Delay = 0; Speed = 32 }
        ) {
            { Set-WUKeyboardRepeat -Delay $Delay -Speed $Speed } | Should -Throw
            $script:SystemParameters.Count | Should -Be 0
        }
    }

    Context 'Set-WUPointerSpeed' {
        It 'stores mouse speed <Speed>' -ForEach @(
            @{ Speed = 1 }
            @{ Speed = 20 }
        ) {
            Set-WUPointerSpeed -Speed $Speed

            # SPI_SETMOUSESPEED is 0x71.
            $script:SystemParameters[0x71] | Should -Be $Speed
        }

        It 'stores the Precision Touchpad speed in the user registry' {
            Set-WUPointerSpeed -Speed 15 -Device PrecisionTouchpad

            $script:Registry['Registry::HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\PrecisionTouchPad\CursorSpeed'] | Should -Be 15
            $script:SystemParameters.Count | Should -Be 0
        }

        It 'rejects speed <Speed>' -ForEach @(
            @{ Speed = 0 }
            @{ Speed = 21 }
        ) {
            { Set-WUPointerSpeed -Speed $Speed } | Should -Throw
            $script:SystemParameters.Count | Should -Be 0
        }
    }

    Context 'Set-WUWheelScrollLines' {
        It 'stores <Lines> lines' -ForEach @(
            @{ Lines = 0 }
            @{ Lines = 100 }
        ) {
            Set-WUWheelScrollLines -Lines $Lines

            # SPI_SETWHEELSCROLLLINES is 0x69.
            $script:SystemParameters[0x69] | Should -Be $Lines
        }

        It 'rejects 101 lines' {
            { Set-WUWheelScrollLines -Lines 101 } | Should -Throw
            $script:SystemParameters.Count | Should -Be 0
        }
    }

    It 'stores client-area animation <Enabled> as <Expected>' -ForEach @(
        @{ Enabled = $true; Expected = 1 }
        @{ Enabled = $false; Expected = 0 }
    ) {
        Set-WUWindowsAnimation -Enabled $Enabled

        # SPI_SETCLIENTAREAANIMATION is 0x1043.
        $script:SystemParameters[0x1043] | Should -Be $Expected
    }

    It 'stores <Name> = <Expected> when <Command> runs with <Value>' -ForEach @(
        @{ Command = 'Set-WUExplorerFileExtensions'; Value = $true; Name = 'HideFileExt'; Expected = 0 }
        @{ Command = 'Set-WUExplorerFileExtensions'; Value = $false; Name = 'HideFileExt'; Expected = 1 }
        @{ Command = 'Set-WUExplorerHiddenFiles'; Value = $true; Name = 'Hidden'; Expected = 1 }
        @{ Command = 'Set-WUExplorerHiddenFiles'; Value = $false; Name = 'Hidden'; Expected = 2 }
    ) {
        & $Command -Show $Value

        $script:Registry["Registry::HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced\$Name"] | Should -Be $Expected
    }

    It 'turns off the inactivity lock policy' {
        Disable-WUAutomaticLock

        $script:Registry['Registry::HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System\InactivityTimeoutSecs'] | Should -Be 0
    }

    It 'schedules automatic Windows Update installation' {
        Enable-WUAutomaticUpdate

        $policy = 'Registry::HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\AU'
        $script:Registry["$policy\AUOptions"] | Should -Be 4
        $script:Registry["$policy\NoAutoUpdate"] | Should -Be 0
    }

    Context 'Enable-WUSleep' {
        It 'sets the sleep timeout for <PowerSource> to <Minutes> minutes' -ForEach @(
            @{ PowerSource = 'AC'; Minutes = 1; Expected = @('standby-timeout-ac') }
            @{ PowerSource = 'Battery'; Minutes = 1440; Expected = @('standby-timeout-dc') }
            @{ PowerSource = 'Both'; Minutes = 30; Expected = @('standby-timeout-ac', 'standby-timeout-dc') }
        ) {
            Enable-WUSleep -PowerSource $PowerSource -Minutes $Minutes

            @($script:PowerSettings.Keys | Sort-Object) | Should -Be $Expected
            foreach ($setting in $Expected) { $script:PowerSettings[$setting] | Should -Be $Minutes }
        }

        It 'rejects <Minutes> minutes' -ForEach @(
            @{ Minutes = 0 }
            @{ Minutes = 1441 }
        ) {
            { Enable-WUSleep -Minutes $Minutes } | Should -Throw
            $script:PowerSettings.Count | Should -Be 0
        }
    }

    It 'changes nothing when <Command> runs with WhatIf' -ForEach @(
        @{ Command = 'Set-WUKeyboardRepeat'; Parameters = @{ Delay = 1; Speed = 20 } }
        @{ Command = 'Set-WUPointerSpeed'; Parameters = @{ Speed = 10 } }
        @{ Command = 'Set-WUPointerSpeed'; Parameters = @{ Speed = 10; Device = 'PrecisionTouchpad' } }
        @{ Command = 'Set-WUWheelScrollLines'; Parameters = @{ Lines = 3 } }
        @{ Command = 'Set-WUWindowsAnimation'; Parameters = @{ Enabled = $false } }
        @{ Command = 'Set-WUExplorerFileExtensions'; Parameters = @{ Show = $true } }
        @{ Command = 'Set-WUExplorerHiddenFiles'; Parameters = @{ Show = $true } }
        @{ Command = 'Disable-WUAutomaticLock'; Parameters = @{} }
        @{ Command = 'Enable-WUAutomaticUpdate'; Parameters = @{} }
        @{ Command = 'Enable-WUSleep'; Parameters = @{} }
    ) {
        & $Command @Parameters -WhatIf

        $script:SystemParameters.Count + $script:Registry.Count + $script:PowerSettings.Count | Should -Be 0
    }
}
