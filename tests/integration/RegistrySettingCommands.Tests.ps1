$runRegistrySettings = $env:PSWINUTIL_RUN_REGISTRY_SETTINGS_INTEGRATION -eq '1'

BeforeAll {
    . (Join-Path -Path $PSScriptRoot -ChildPath '../TestBootstrap.ps1')
    $script:RegistryConfig = Import-PowerShellDataFile (Join-Path $repositoryRoot 'output/PSWinUtil/data/RegistryConfig.psd1')
}

Describe 'Windows setting command state transitions' -Skip:(-not $runRegistrySettings) {
    It 'sets every supported mode for <Setting>' -TestCases @(
        @{ Setting = 'AdvertisingId'; Command = 'Set-WUAdvertisingIdMode'; Parameter = 'Mode'; Options = @('Disabled', 'Default') }
        @{ Setting = 'WindowsUpdateNotificationLevel'; Command = 'Set-WUWindowsUpdateNotificationLevel'; Parameter = 'Level'; Options = @('None', 'RestartWarningsOnly', 'Default') }
    ) {
        param($Setting, $Command, $Parameter, $Options)
        $definition = $script:RegistryConfig.Configs | Where-Object { $_.Name -eq $Setting }
        $saved = @(
            foreach ($property in ($definition.Targets | Select-Object -First 1).Properties) {
                [pscustomobject]@{ Path = $property.Path; Name = $property.Name; Stored = (Get-WURegistryProperty -Path $property.Path -Name $property.Name) }
            }
        )
        try {
            foreach ($option in $Options) {
                $parameters = @{ $Parameter = $option }
                & $Command @parameters
                (Get-WURegistrySetting -Name $Setting).State | Should -Be $option
            }
            $parameters = @{ $Parameter = ($Options | Select-Object -First 1); WhatIf = $true }
            & $Command @parameters
            (Get-WURegistrySetting -Name $Setting).State | Should -Be $Options[-1]
        } finally {
            foreach ($property in $saved) {
                if ($null -eq $property.Stored) {
                    Remove-WURegistryProperty -Path $property.Path -Name $property.Name
                } else {
                    Set-WURegistryProperty -Path $property.Path -Name $property.Name -Value $property.Stored.Value -Type $property.Stored.Type
                }
            }
        }
    }

    It 'enables, disables and previews <Setting> through public commands' -TestCases @(
        @{ Setting = 'AppLaunchTracking' }
        @{ Setting = 'AppSuggestions' }
        @{ Setting = 'DarkMode' }
        @{ Setting = 'EdgeFirstRunExperience' }
        @{ Setting = 'FileHistory' }
        @{ Setting = 'LockScreen' }
        @{ Setting = 'LockWorkstation' }
        @{ Setting = 'LongPaths' }
        @{ Setting = 'RequireSignInOnWakeup' }
        @{ Setting = 'SaveZoneInformation' }
        @{ Setting = 'SmartScreenInShell' }
        @{ Setting = 'Uac' }
        @{ Setting = 'WebsiteAccessToLanguageList' }
        @{ Setting = 'Widgets' }
        @{ Setting = 'WindowsHelloForBusiness' }
        @{ Setting = 'WindowsMediaPlayerFirstUseDialogBoxes' }
        @{ Setting = 'WindowsSecurityAllNotifications' }
        @{ Setting = 'WindowsSecurityNonCriticalNotifications' }
    ) {
        param($Setting)
        # The catalog locates values for snapshot/restore only. Expected public
        # transitions are specified by this test, not read from catalog options.
        $definition = $script:RegistryConfig.Configs | Where-Object { $_.Name -eq $Setting }
        $saved = @(
            foreach ($property in ($definition.Targets | Select-Object -First 1).Properties) {
                [pscustomobject]@{ Path = $property.Path; Name = $property.Name; Stored = (Get-WURegistryProperty -Path $property.Path -Name $property.Name) }
            }
        )
        try {
            & "Enable-WU$Setting"
            (Get-WURegistrySetting -Name $Setting).State | Should -Be 'Enable'
            & "Disable-WU$Setting" -WhatIf
            (Get-WURegistrySetting -Name $Setting).State | Should -Be 'Enable'
            & "Disable-WU$Setting"
            (Get-WURegistrySetting -Name $Setting).State | Should -Be 'Disable'
            & "Disable-WU$Setting"
            (Get-WURegistrySetting -Name $Setting).State | Should -Be 'Disable'
            & "Enable-WU$Setting" -WhatIf
            (Get-WURegistrySetting -Name $Setting).State | Should -Be 'Disable'
        } finally {
            foreach ($property in $saved) {
                if ($null -eq $property.Stored) {
                    Remove-WURegistryProperty -Path $property.Path -Name $property.Name
                } else {
                    Set-WURegistryProperty -Path $property.Path -Name $property.Name -Value $property.Stored.Value -Type $property.Stored.Type
                }
            }
        }
    }
}

# The expected values come from the "Display options for update notifications" policy in WindowsUpdate.admx, not from
# the module's registry catalog, and the test reads them through the .NET registry API instead of the module.
Describe 'Set-WUWindowsUpdateNotificationLevel policy values' -Skip:(-not $runRegistrySettings) {
    BeforeAll {
        $script:PolicyKey = 'Software\Policies\Microsoft\Windows\WindowsUpdate'
        $script:PolicyValueNames = @('SetUpdateNotificationLevel', 'UpdateNotificationLevel')

        function Get-TestPolicyValue {
            $key = [Microsoft.Win32.Registry]::LocalMachine.OpenSubKey($script:PolicyKey)
            try {
                foreach ($name in $script:PolicyValueNames) {
                    if ($key -and $key.GetValueNames() -contains $name) {
                        '{0}={1}:{2}' -f $name, $key.GetValueKind($name), $key.GetValue($name)
                    } else {
                        "$name=absent"
                    }
                }
            } finally {
                if ($key) { $key.Dispose() }
            }
        }
    }

    BeforeEach {
        $script:Saved = @(
            foreach ($name in $script:PolicyValueNames) {
                [pscustomobject]@{ Name = $name; Stored = (Get-WURegistryProperty -Path "Registry::HKEY_LOCAL_MACHINE\$script:PolicyKey" -Name $name) }
            }
        )
    }

    AfterEach {
        foreach ($property in $script:Saved) {
            if ($null -eq $property.Stored) {
                Remove-WURegistryProperty -Path "Registry::HKEY_LOCAL_MACHINE\$script:PolicyKey" -Name $property.Name
            } else {
                Set-WURegistryProperty -Path "Registry::HKEY_LOCAL_MACHINE\$script:PolicyKey" -Name $property.Name -Value $property.Stored.Value -Type $property.Stored.Type
            }
        }
    }

    It 'writes the policy values for <Level>' -TestCases @(
        @{ Level = 'RestartWarningsOnly'; Expected = @('SetUpdateNotificationLevel=DWord:1', 'UpdateNotificationLevel=DWord:1') }
        @{ Level = 'None'; Expected = @('SetUpdateNotificationLevel=DWord:1', 'UpdateNotificationLevel=DWord:2') }
        @{ Level = 'Default'; Expected = @('SetUpdateNotificationLevel=absent', 'UpdateNotificationLevel=absent') }
    ) {
        Set-WUWindowsUpdateNotificationLevel -Level $Level

        @(Get-TestPolicyValue) | Should -Be $Expected
    }
}
