function Invoke-WUGitRebaseBase {
    <#
    .SYNOPSIS
    Rebases a local base branch onto the corresponding remote branch.

    .DESCRIPTION
    Rebases a local base branch onto the corresponding remote branch.

    .PARAMETER Branch
    Specifies the Git branch name.

    .PARAMETER Remote
    Specifies the Git remote name.

    .PARAMETER Path
    Specifies the working directory.

    .EXAMPLE
    Invoke-WUGitRebaseBase

    Rebases a local base branch onto the corresponding remote branch.
    #>
    [CmdletBinding(SupportsShouldProcess = $true)]
    param(
        [ValidatePattern('^[^-]')]
        [string]$Branch = 'main',

        [ValidatePattern('^[^-]')]
        [string]$Remote = 'upstream',

        [ValidateNotNullOrEmpty()]
        [string]$Path = '.'
    )

    if (-not $PSCmdlet.ShouldProcess($Path, 'Rebases a local base branch onto the corresponding remote branch')) {
        return
    }

    Invoke-WUGitCommand -Path $Path -ArgumentList @('fetch', $Remote)
    Invoke-WUGitCommand -Path $Path -ArgumentList @('switch', '--no-guess', '--', $Branch)
    Invoke-WUGitCommand -Path $Path -ArgumentList @('rebase', "refs/remotes/$Remote/$Branch")
}
