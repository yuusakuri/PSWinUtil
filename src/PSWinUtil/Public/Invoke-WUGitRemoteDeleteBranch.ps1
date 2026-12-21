function Invoke-WUGitRemoteDeleteBranch {
    <#
    .SYNOPSIS
    Deletes a branch on a Git remote.
    #>
    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    param(
        [Parameter(Mandatory = $true)]
        [ValidatePattern('^[^-]')]
        [string]$Branch,

        [ValidatePattern('^[^-]')]
        [string]$Remote = 'origin',

        [ValidateNotNullOrEmpty()]
        [string]$Path = '.'
    )

    if (-not $PSCmdlet.ShouldProcess($Path, 'Deletes a branch on a Git remote')) {
        return
    }

    Invoke-WUGitCommand -Path $Path -ArgumentList @('push', '--delete', $Remote, $Branch)
}
