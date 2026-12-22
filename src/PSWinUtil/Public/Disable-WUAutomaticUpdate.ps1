function Disable-WUAutomaticUpdate {
    <#
    .SYNOPSIS
    Configures Windows Update to notify before downloading.

    .DESCRIPTION
    Configures Windows Update to notify before downloading.

    .EXAMPLE
    Disable-WUAutomaticUpdate

    Configures Windows Update to notify before downloading.
    #>
    [CmdletBinding(SupportsShouldProcess = $true)]
    param()

    if (-not $PSCmdlet.ShouldProcess('Windows Update policy', 'Configures Windows Update to notify before downloading')) {
        return
    }

    $policy = 'Registry::HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\AU'
    Set-WURegistryProperty -Path $policy -Name 'AUOptions' -Value 2 -Type DWord -Confirm:$false -ErrorAction Stop
    Set-WURegistryProperty -Path $policy -Name 'NoAutoUpdate' -Value 0 -Type DWord -Confirm:$false -ErrorAction Stop
}
