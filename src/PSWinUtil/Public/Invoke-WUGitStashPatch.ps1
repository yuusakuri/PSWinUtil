function Invoke-WUGitStashPatch {
    <#
    .SYNOPSIS
    Shows the patch saved in a Git stash.
    #>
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
