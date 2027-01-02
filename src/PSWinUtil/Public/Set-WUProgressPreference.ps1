function Set-WUProgressPreference {
    [Diagnostics.CodeAnalysis.SuppressMessageAttribute(
        'PSAvoidGlobalVars',
        '',
        Justification = 'PowerShell reads the session progress preference from the global ProgressPreference variable.'
    )]
    [CmdletBinding(SupportsShouldProcess = $true)]
    param(
        [Parameter(Mandatory = $true, Position = 0)]
        [System.Management.Automation.ActionPreference]$Value
    )

    if (-not $PSCmdlet.ShouldProcess('Current PowerShell session', "Set the progress preference to $Value")) {
        return
    }

    $global:ProgressPreference = $Value
}
