function Invoke-WUGitCommitDiscard {
    <#
    .SYNOPSIS
    Restores selected paths in the index and worktree to HEAD.

    .DESCRIPTION
    Restores selected paths in the index and worktree to HEAD.

    .PARAMETER ItemPath
    Specifies the paths to restore, relative to the repository.

    .PARAMETER Path
    Specifies the working directory.

    .EXAMPLE
    Invoke-WUGitCommitDiscard -ItemPath 'file.txt'

    Restores selected paths in the index and worktree to HEAD.
    #>
    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    param(
        [Parameter(Mandatory = $true)]
        [string[]]$ItemPath,

        [ValidateNotNullOrEmpty()]
        [string]$Path = '.'
    )

    if (-not $PSCmdlet.ShouldProcess($Path, 'Restores selected paths in the index and worktree to HEAD')) {
        return
    }

    Invoke-WUGitCommand -Path $Path -ArgumentList (@('--literal-pathspecs', 'restore', '--source=HEAD', '--staged', '--worktree', '--') + $ItemPath)
}
