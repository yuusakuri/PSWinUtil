function Invoke-WUGitPushForceWithLease {
    <#
    .SYNOPSIS
    Pushes a Git branch with a lease that checks the recorded remote state.
    #>
    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    param(
        [ValidatePattern('^[^-]')]
        [string]$Remote = 'origin',

        [ValidatePattern('^[^-]')]
        [string]$Branch = $null,

        [ValidateNotNullOrEmpty()]
        [string]$Path = '.'
    )

    if (-not $PSCmdlet.ShouldProcess($Path, 'Pushes a Git branch with a lease that checks the recorded remote state')) {
        return
    }

    $arguments = @('push', '--force-with-lease', $Remote)
    if ($Branch) {
        $arguments += $Branch
    }
    Invoke-WUGitCommand -Path $Path -ArgumentList $arguments
}
