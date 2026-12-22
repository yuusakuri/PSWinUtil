function Invoke-WUGitDiffUncommittedFiles {
    <#
    .SYNOPSIS
    Lists changed Git paths for uncommitted tracked changes.

    .DESCRIPTION
    Lists changed Git paths for uncommitted tracked changes.

    .PARAMETER Path
    Specifies the working directory.

    .EXAMPLE
    Invoke-WUGitDiffUncommittedFiles

    Lists changed Git paths for uncommitted tracked changes.
    #>
    [Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSUseSingularNouns', '', Justification = 'Files identifies the BashStock operation for listing changed paths.')]
    [CmdletBinding()]
    [OutputType([string])]
    param(
        [ValidateNotNullOrEmpty()]
        [string]$Path = '.'
    )

    (Invoke-WUGitCommand -Path $Path -ArgumentList @('diff', '--name-only', '-z', 'HEAD', '--') -CaptureOutput) -split [char]0 | Where-Object { $_ }
}
