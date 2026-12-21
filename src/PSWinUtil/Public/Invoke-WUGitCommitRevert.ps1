function Invoke-WUGitCommitRevert {
    <#
    .SYNOPSIS
    Reverts a Git commit.

    .DESCRIPTION
    Reverts a Git commit.

    .PARAMETER Revision
    Specifies the Git revision.

    .PARAMETER Path
    Specifies the working directory.

    .EXAMPLE
    Invoke-WUGitCommitRevert -Revision HEAD~1

    Reverts a Git commit.
    #>
    [CmdletBinding(SupportsShouldProcess = $true)]
    param(
        [Parameter(Mandatory = $true)]
        [ValidatePattern('^[^-]')]
        [string]$Revision,

        [ValidateNotNullOrEmpty()]
        [string]$Path = '.'
    )

    if (-not $PSCmdlet.ShouldProcess($Path, 'Reverts a Git commit')) {
        return
    }

    Invoke-WUGitCommand -Path $Path -ArgumentList @('revert', '--no-edit', $Revision)
}
