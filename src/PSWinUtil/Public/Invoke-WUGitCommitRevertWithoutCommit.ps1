function Invoke-WUGitCommitRevertWithoutCommit {
    [CmdletBinding(SupportsShouldProcess = $true)]
    param(
        [Parameter(Mandatory = $true)]
        [ValidatePattern('^[^-]')]
        [string]$Revision,

        [ValidateNotNullOrEmpty()]
        [string]$Path = '.'
    )

    if (-not $PSCmdlet.ShouldProcess($Path, 'Reverts a Git commit and leaves the result staged')) {
        return
    }

    Invoke-WUGitCommand -Path $Path -ArgumentList @('revert', '--no-commit', $Revision)
}
