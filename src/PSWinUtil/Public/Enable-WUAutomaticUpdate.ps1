function Enable-WUAutomaticUpdate {
    <#
    .SYNOPSIS
    Enables scheduled Windows Update installation.

    .DESCRIPTION
    Enables scheduled Windows Update installation.

    .EXAMPLE
    Enable-WUAutomaticUpdate

    Enables scheduled Windows Update installation.
    #>
    [CmdletBinding(SupportsShouldProcess = $true)]
    param()

    if (-not $PSCmdlet.ShouldProcess('Windows Update policy', 'Enables scheduled Windows Update installation')) {
        return
    }

    $policy = 'Registry::HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\AU'
    Set-WURegistryProperty -Path $policy -Name 'AUOptions' -Value 4 -Type DWord -Confirm:$false -ErrorAction Stop
    Set-WURegistryProperty -Path $policy -Name 'NoAutoUpdate' -Value 0 -Type DWord -Confirm:$false -ErrorAction Stop
}
