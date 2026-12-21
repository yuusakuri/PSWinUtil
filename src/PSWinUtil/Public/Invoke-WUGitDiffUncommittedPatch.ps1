function Invoke-WUGitDiffUncommittedPatch {
    <#
    .SYNOPSIS
    Shows the Git patch for uncommitted tracked changes.

    .DESCRIPTION
    Shows the Git patch for uncommitted tracked changes.

    .PARAMETER Path
    Specifies the working directory.

    .EXAMPLE
    Invoke-WUGitDiffUncommittedPatch

    Shows the Git patch for uncommitted tracked changes.
    #>
    [CmdletBinding()]
    [OutputType([string])]
    param(
        [ValidateNotNullOrEmpty()]
        [string]$Path = '.'
    )

    (Invoke-WUGitCommand -Path $Path -ArgumentList @('diff', 'HEAD', '--') -CaptureOutput)
}
