function Invoke-WUGitPush {
    <#
    .SYNOPSIS
    Pushes a Git branch to a remote.
    #>
    [CmdletBinding(SupportsShouldProcess = $true)]
    param(
        [ValidatePattern('^[^-]')]
        [string]$Remote = 'origin',

        [ValidatePattern('^[^-]')]
        [string]$Branch = $null,

        [ValidateNotNullOrEmpty()]
        [string]$Path = '.'
    )

    if (-not $PSCmdlet.ShouldProcess($Path, 'Pushes a Git branch to a remote')) {
        return
    }

    $arguments = @('push', $Remote)
    if ($Branch) {
        $arguments += $Branch
    }
    Invoke-WUGitCommand -Path $Path -ArgumentList $arguments
}
