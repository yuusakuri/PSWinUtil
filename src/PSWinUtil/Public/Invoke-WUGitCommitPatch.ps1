function Invoke-WUGitCommitPatch {
    <#
    .SYNOPSIS
    Shows the patch introduced by a Git commit.

    .DESCRIPTION
    Shows the patch introduced by a Git commit.

    .PARAMETER Revision
    Specifies the Git revision.

    .PARAMETER Path
    Specifies the working directory.

    .EXAMPLE
    Invoke-WUGitCommitPatch

    Shows the patch introduced by a Git commit.
    #>
    [CmdletBinding()]
    [OutputType([string])]
    param(
        [ValidatePattern('^[^-]')]
        [string]$Revision = 'HEAD',

        [ValidateNotNullOrEmpty()]
        [string]$Path = '.'
    )

    Invoke-WUGitCommand -Path $Path -ArgumentList @('show', '--format=', $Revision, '--') -CaptureOutput
}
