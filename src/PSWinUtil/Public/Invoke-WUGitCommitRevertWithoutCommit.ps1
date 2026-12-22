function Invoke-WUGitCommitRevertWithoutCommit {
    <#
    .SYNOPSIS
    Reverts a Git commit and leaves the result staged.

    .DESCRIPTION
    Reverts a Git commit and leaves the result staged.

    .PARAMETER Revision
    Specifies the Git revision.

    .PARAMETER Path
    Specifies the working directory.

    .EXAMPLE
    Invoke-WUGitCommitRevertWithoutCommit -Revision HEAD~1

    Reverts a Git commit and leaves the result staged.
    #>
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
