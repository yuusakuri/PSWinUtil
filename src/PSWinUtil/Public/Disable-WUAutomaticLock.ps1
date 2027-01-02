function Disable-WUAutomaticLock {
    [CmdletBinding(SupportsShouldProcess = $true)]
    param()

    if (-not $PSCmdlet.ShouldProcess('machine inactivity policy', 'Disables automatic locking after a period of user inactivity')) {
        return
    }

    Set-WURegistryProperty -Path 'Registry::HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System' -Name 'InactivityTimeoutSecs' -Value 0 -Type DWord -Confirm:$false -ErrorAction Stop
}
