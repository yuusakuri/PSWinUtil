function Invoke-WUGitReset {
    <#
    .SYNOPSIS
    Resets Git to the specified revision using the selected mode.
    #>
    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    param(
        [Parameter(Mandatory = $true)]
        [ValidatePattern('^[^-]')]
        [string]$Revision,

        [Parameter(Mandatory = $true)]
        [ValidateSet('Soft', 'Mixed', 'Hard', 'Keep', 'Merge')]
        [string]$Mode,

        [ValidateNotNullOrEmpty()]
        [string]$Path = '.'
    )

    if (-not $PSCmdlet.ShouldProcess($Path, 'Resets Git to the specified revision using the selected mode')) {
        return
    }

    Invoke-WUGitCommand -Path $Path -ArgumentList @('reset', ('--' + $Mode.ToLowerInvariant()), $Revision, '--')
}
