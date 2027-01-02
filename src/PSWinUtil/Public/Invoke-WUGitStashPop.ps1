function Invoke-WUGitStashPop {
    [CmdletBinding(SupportsShouldProcess = $true)]
    param(
        [ValidatePattern('^[^-]')]
        [string]$Stash = 'stash@{0}',

        [ValidateNotNullOrEmpty()]
        [string]$Path = '.'
    )

    if (-not $PSCmdlet.ShouldProcess($Path, 'Applies and removes a Git stash')) {
        return
    }

    Invoke-WUGitCommand -Path $Path -ArgumentList @('stash', 'pop', $Stash)
}
