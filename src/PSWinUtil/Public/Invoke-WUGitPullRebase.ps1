function Invoke-WUGitPullRebase {
    <#
    .SYNOPSIS
    Pulls remote changes into the current branch with rebase.

    .DESCRIPTION
    Pulls remote changes into the current branch with rebase.

    .PARAMETER Remote
    Specifies the Git remote name.

    .PARAMETER Branch
    Specifies the Git branch name.

    .PARAMETER Path
    Specifies the working directory.

    .EXAMPLE
    Invoke-WUGitPullRebase

    Pulls remote changes into the current branch with rebase.
    #>
    [CmdletBinding(SupportsShouldProcess = $true)]
    param(
        [ValidatePattern('^[^-]')]
        [string]$Remote,

        [ValidatePattern('^[^-]')]
        [string]$Branch,

        [ValidateNotNullOrEmpty()]
        [string]$Path = '.'
    )

    if (-not $PSCmdlet.ShouldProcess($Path, 'Pulls remote changes into the current branch with rebase')) {
        return
    }

    $arguments = @('pull', '--rebase')
    if ($Remote) {
        $arguments += $Remote
    }
    if ($Branch) {
        if (-not $Remote) {
            throw 'Specify Remote when specifying Branch.'
        }
        $arguments += $Branch
    }
    Invoke-WUGitCommand -Path $Path -ArgumentList $arguments
}
