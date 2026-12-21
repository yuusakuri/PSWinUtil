function Invoke-WUGitDiffUncommittedPatch {
    <#
    .SYNOPSIS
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
