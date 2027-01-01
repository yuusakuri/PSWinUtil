function Invoke-WUGitDiffUncommittedPatch {
    [CmdletBinding()]
    [OutputType([string])]
    param(
        [ValidateNotNullOrEmpty()]
        [string]$Path = '.'
    )

    (Invoke-WUGitCommand -Path $Path -ArgumentList @('diff', 'HEAD', '--') -CaptureOutput)
}
