BeforeAll {
    . (Join-Path -Path $PSScriptRoot -ChildPath '../TestBootstrap.ps1')
}

Describe 'Windows Update commands' {
    It 'reports <Expected> when <Available> updates are available' -ForEach @(
        @{ Available = 'feature'; Expected = $true }
        @{ Available = 'only quality'; Expected = $false }
    ) {
        Set-Content -LiteralPath (Join-Path -Path $TestDrive -ChildPath 'available.txt') -Value $Available
        # The stub answers like Windows Update: each classification has its own updates.
        Mock Get-WUAvailableWindowsUpdate -ModuleName PSWinUtil {
            $available = Get-Content -LiteralPath 'TestDrive:\available.txt'
            if ($UpdateType -eq 'FeatureUpdate' -and $available -eq 'feature') { [pscustomobject]@{ Title = 'Windows 11, version 25H2' } }
            if ($UpdateType -eq 'QualityUpdate') { [pscustomobject]@{ Title = 'Cumulative Update' } }
        }

        Test-WUNewWindowsFeatureUpdate | Should -Be $Expected
    }

    # Install-WUWindowsUpdate needs administrator rights and real Windows Update results, so the batching rule is tested directly.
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
        Mock Get-WUAvailableWindowsUpdate -ModuleName PSWinUtil { throw 'Windows Update was searched.' }

        { Install-WUWindowsUpdate -WhatIf } | Should -Not -Throw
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
