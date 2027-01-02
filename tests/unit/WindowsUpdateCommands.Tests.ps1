$isAdministrator = ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole(
    [Security.Principal.WindowsBuiltInRole]::Administrator
)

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

    It 'asks for an elevated session before searching for updates' -Skip:$isAdministrator {
        Mock Get-WUAvailableWindowsUpdate -ModuleName PSWinUtil { throw 'Windows Update was searched.' }

        { Install-WUWindowsUpdate -Confirm:$false } | Should -Throw '*elevated PowerShell session*'
    }

    It 'does not search or install updates under WhatIf' {
        Mock Get-WUAvailableWindowsUpdate -ModuleName PSWinUtil { throw 'Windows Update was searched.' }

        { Install-WUWindowsUpdate -WhatIf } | Should -Not -Throw
    }
}

# Install-WUWindowsUpdate checks for administrator rights before it uses Windows Update, so these tests run only in an elevated session such as CI.
Describe 'Install-WUWindowsUpdate' -Skip:(-not $isAdministrator) {
    BeforeEach {
        $script:InstalledBatches = [System.Collections.Generic.List[string]]::new()
        $script:RestartTitle = ''
        $script:FailingTitle = ''
        $script:AvailableUpdates = @(
            foreach ($update in @(
                    @{ Title = 'a'; Impact = 0 }
                    @{ Title = 'b'; Impact = 1 }
                    @{ Title = 'c'; Impact = 2 }
                    @{ Title = 'd'; Impact = 2 }
                    @{ Title = 'e'; Impact = 0 }
                )) {
                $fakeUpdate = [pscustomobject]@{
                    Title = $update.Title
                    EulaAccepted = $false
                    InstallationBehavior = [pscustomobject]@{ Impact = $update.Impact }
                    Categories = @([pscustomobject]@{ CategoryID = '0fa1201d-4330-4fa8-8ae9-b877473b6441' })
                }
                $fakeUpdate | Add-Member -MemberType ScriptMethod -Name AcceptEula -Value { $this.EulaAccepted = $true }
                $fakeUpdate
            }
        )

        # A fake Windows Update agent that finds the updates above and records each installation batch.
        Mock -CommandName New-Object -ModuleName PSWinUtil -ParameterFilter { $ComObject -eq 'Microsoft.Update.UpdateColl' } -MockWith {
            , [System.Collections.ArrayList]::new()
        }
        Mock -CommandName New-Object -ModuleName PSWinUtil -ParameterFilter { $ComObject -eq 'Microsoft.Update.Session' } -MockWith {
            $session = [pscustomobject]@{}
            $session | Add-Member -MemberType ScriptMethod -Name CreateUpdateSearcher -Value {
                $searcher = [pscustomobject]@{}
                $searcher | Add-Member -MemberType ScriptMethod -Name Search -Value {
                    [pscustomobject]@{ ResultCode = 2; Updates = $script:AvailableUpdates }
                }
                $searcher
            }
            $session | Add-Member -MemberType ScriptMethod -Name CreateUpdateDownloader -Value {
                $downloader = [pscustomobject]@{ Updates = $null }
                $downloader | Add-Member -MemberType ScriptMethod -Name Download -Value {
                    [pscustomobject]@{ ResultCode = 2 }
                }
                $downloader
            }
            $session | Add-Member -MemberType ScriptMethod -Name CreateUpdateInstaller -Value {
                $installer = [pscustomobject]@{ Updates = $null }
                $installer | Add-Member -MemberType ScriptMethod -Name Install -Value {
                    $titles = @($this.Updates | ForEach-Object { $_.Title })
                    $script:InstalledBatches.Add($titles -join ',')
                    $resultCode = 2
                    if ($titles -contains $script:FailingTitle) {
                        $resultCode = 4
                    }
                    $result = [pscustomobject]@{
                        ResultCode = $resultCode
                        RebootRequired = $titles -contains $script:RestartTitle
                        Titles = $titles
                    }
                    $result | Add-Member -MemberType ScriptMethod -Name GetUpdateResult -Value {
                        param([int]$Index)

                        $updateResultCode = 2
                        if ($this.Titles[$Index] -eq $script:FailingTitle) {
                            $updateResultCode = 4
                        }
                        [pscustomobject]@{ ResultCode = $updateResultCode; HResult = -2145124329 }
                    }
                    $result
                }
                $installer
            }
            $session
        }
    }

    It 'installs each exclusive update in its own batch without reordering' {
        $result = Install-WUWindowsUpdate -Confirm:$false

        @($script:InstalledBatches) | Should -Be @('a,b', 'c', 'd', 'e')
        @($result.Title) | Should -Be @('a', 'b', 'c', 'd', 'e')
        @($result.PendingTitle) | Should -HaveCount 0
        $result.RebootRequired | Should -BeFalse
        @($script:AvailableUpdates | Where-Object { -not $_.EulaAccepted }) | Should -HaveCount 0
    }

    It 'stops after a batch that needs a restart and reports the rest as pending' {
        $script:RestartTitle = 'c'

        $result = Install-WUWindowsUpdate -Confirm:$false

        @($script:InstalledBatches) | Should -Be @('a,b', 'c')
        @($result.Title) | Should -Be @('a', 'b', 'c')
        @($result.PendingTitle) | Should -Be @('d', 'e')
        $result.RebootRequired | Should -BeTrue
    }

    It 'reports each update that fails to install' {
        $script:FailingTitle = 'b'

        { Install-WUWindowsUpdate -Confirm:$false } | Should -Throw '*result code 4*b (HRESULT -2145124329)*'

        @($script:InstalledBatches) | Should -Be @('a,b')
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
