BeforeAll {
    Import-Module (Join-Path -Path $PSScriptRoot -ChildPath '../../output/PSWinUtil/PSWinUtil.psd1') -Force
}

Describe 'Windows Update commands' {
    It 'reports a pending feature update' {
        Mock Get-WUAvailableWindowsUpdate -ModuleName PSWinUtil { [pscustomobject]@{ Title = 'Windows 11' } }
        Test-WUNewWindowsFeatureUpdate | Should -BeTrue
        Should -Invoke Get-WUAvailableWindowsUpdate -ModuleName PSWinUtil -Times 1 -Exactly -ParameterFilter { $UpdateType -eq 'FeatureUpdate' }
    }

    It 'places each exclusive update in its own batch without reordering' {
        InModuleScope PSWinUtil {
            $updates = @(
                [pscustomobject]@{ Title = 'a'; InstallationBehavior = @{ Impact = 0 } }
                [pscustomobject]@{ Title = 'b'; InstallationBehavior = @{ Impact = 1 } }
                [pscustomobject]@{ Title = 'c'; InstallationBehavior = @{ Impact = 2 } }
                [pscustomobject]@{ Title = 'd'; InstallationBehavior = @{ Impact = 2 } }
                [pscustomobject]@{ Title = 'e'; InstallationBehavior = @{ Impact = 0 } }
            )
            $batches = @(Get-WUWindowsUpdateBatch -Update $updates)
            $batches | Should -HaveCount 4
            @($batches | ForEach-Object { $_.Updates.Title -join ',' }) | Should -Be @('a,b', 'c', 'd', 'e')
        }
    }

    It 'does not search or install updates under WhatIf' {
        Mock Get-WUAvailableWindowsUpdate -ModuleName PSWinUtil {}
        Install-WUWindowsUpdate -WhatIf
        Should -Invoke Get-WUAvailableWindowsUpdate -ModuleName PSWinUtil -Times 0 -Exactly
    }
}

Describe 'USB file system read-only checks' {
    It 'uses a read-only check for <FileSystem>' -ForEach @(
        @{ FileSystem = 'FAT32' }
        @{ FileSystem = 'exFAT' }
    ) {
        Mock Select-WUUsbPartition -ModuleName PSWinUtil { [pscustomobject]@{ DriveLetter = 'X' } }
        Mock Get-Volume -ModuleName PSWinUtil { [pscustomobject]@{ FileSystem = $FileSystem } }
        Mock Repair-Volume -ModuleName PSWinUtil {}
        Mock Invoke-WUNativeCommand -ModuleName PSWinUtil {}

        Repair-WUUsbFileSystem -DriveLetter X -ScanOnly -Confirm:$false
        Should -Invoke Repair-Volume -ModuleName PSWinUtil -Times 0 -Exactly
        Should -Invoke Invoke-WUNativeCommand -ModuleName PSWinUtil -Times 1 -Exactly -ParameterFilter {
            $Command -eq 'chkdsk.exe' -and ($ArgumentList -join '|') -eq 'X:'
        }
    }
}
