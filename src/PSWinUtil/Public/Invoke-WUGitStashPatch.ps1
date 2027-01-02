function Invoke-WUGitStashPatch {
    [CmdletBinding()]
    [OutputType([string])]
    param(
        [ValidatePattern('^[^-]')]
        [string]$Stash = 'stash@{0}',

        [ValidateNotNullOrEmpty()]
        [string]$Path = '.'
    )

    Invoke-WUGitCommand -Path $Path -ArgumentList @('stash', 'show', '--patch', $Stash) -CaptureOutput
}
