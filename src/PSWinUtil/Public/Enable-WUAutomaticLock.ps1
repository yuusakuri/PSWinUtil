function Enable-WUAutomaticLock {
    [CmdletBinding(SupportsShouldProcess = $true)]
    param(
        [Parameter(Mandatory = $true)]
        [ValidateRange(1, 599940)]
        [int]$Seconds
    )

    if (-not $PSCmdlet.ShouldProcess('machine inactivity policy', 'Enables automatic locking after a period of user inactivity')) {
        return
    }

    Set-WURegistryProperty -Path 'Registry::HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System' -Name 'InactivityTimeoutSecs' -Value $Seconds -Type DWord -Confirm:$false -ErrorAction Stop
}
