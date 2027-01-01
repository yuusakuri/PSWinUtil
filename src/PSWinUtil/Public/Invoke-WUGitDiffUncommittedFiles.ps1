function Invoke-WUGitDiffUncommittedFiles {
    [Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSUseSingularNouns', '', Justification = 'Files identifies the BashStock operation for listing changed paths.')]
    [CmdletBinding()]
    [OutputType([string])]
    param(
        [ValidateNotNullOrEmpty()]
        [string]$Path = '.'
    )

    (Invoke-WUGitCommand -Path $Path -ArgumentList @('diff', '--name-only', '-z', 'HEAD', '--') -CaptureOutput) -split [char]0 | Where-Object { $_ }
}
