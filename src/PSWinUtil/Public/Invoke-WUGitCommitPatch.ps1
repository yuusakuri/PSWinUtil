function Invoke-WUGitCommitPatch {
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
