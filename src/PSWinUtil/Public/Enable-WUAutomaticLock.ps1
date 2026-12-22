function Enable-WUAutomaticLock {
    <#
    .SYNOPSIS
    Enables automatic locking after a period of user inactivity.

    .DESCRIPTION
    Enables automatic locking after a period of user inactivity.

    .PARAMETER Seconds
    Specifies the idle time in seconds.

    .EXAMPLE
    Enable-WUAutomaticLock -Seconds 300

    Enables automatic locking after a period of user inactivity.
    #>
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
