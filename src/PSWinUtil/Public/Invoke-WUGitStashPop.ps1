function Invoke-WUGitStashPop {
    <#
    .SYNOPSIS
    Applies and removes a Git stash.

    .DESCRIPTION
    Applies and removes a Git stash.

    .PARAMETER Stash
    Specifies the Git stash reference.

    .PARAMETER Path
    Specifies the working directory.

    .EXAMPLE
    Invoke-WUGitStashPop

    Applies and removes a Git stash.
    #>
    [CmdletBinding(SupportsShouldProcess = $true)]
    param(
        [ValidatePattern('^[^-]')]
        [string]$Stash = 'stash@{0}',

        [ValidateNotNullOrEmpty()]
        [string]$Path = '.'
    )

    if (-not $PSCmdlet.ShouldProcess($Path, 'Applies and removes a Git stash')) {
        return
    }

    Invoke-WUGitCommand -Path $Path -ArgumentList @('stash', 'pop', $Stash)
}
