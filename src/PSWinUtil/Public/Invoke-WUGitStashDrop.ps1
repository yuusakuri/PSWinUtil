function Invoke-WUGitStashDrop {
    <#
    .SYNOPSIS
    Removes a Git stash.

    .DESCRIPTION
    Removes a Git stash.

    .PARAMETER Stash
    Specifies the Git stash reference.

    .PARAMETER Path
    Specifies the working directory.

    .EXAMPLE
    Invoke-WUGitStashDrop

    Removes a Git stash.
    #>
    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    param(
        [ValidatePattern('^[^-]')]
        [string]$Stash = 'stash@{0}',

        [ValidateNotNullOrEmpty()]
        [string]$Path = '.'
    )

    if (-not $PSCmdlet.ShouldProcess($Path, 'Removes a Git stash')) {
        return
    }

    Invoke-WUGitCommand -Path $Path -ArgumentList @('stash', 'drop', $Stash)
}
