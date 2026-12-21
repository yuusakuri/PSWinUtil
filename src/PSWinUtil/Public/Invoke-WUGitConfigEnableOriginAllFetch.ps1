function Invoke-WUGitConfigEnableOriginAllFetch {
    <#
    .SYNOPSIS
    Configures origin to fetch all remote branches.

    .DESCRIPTION
    Configures origin to fetch all remote branches.

    .PARAMETER Path
    Specifies the working directory.

    .EXAMPLE
    Invoke-WUGitConfigEnableOriginAllFetch

    Configures origin to fetch all remote branches.
    #>
    [CmdletBinding(SupportsShouldProcess = $true)]
    param(
        [ValidateNotNullOrEmpty()]
        [string]$Path = '.'
    )

    if (-not $PSCmdlet.ShouldProcess($Path, 'Configures origin to fetch all remote branches')) {
        return
    }

    Invoke-WUGitCommand -Path $Path -ArgumentList @('config', '--local', '--replace-all', 'remote.origin.fetch', '+refs/heads/*:refs/remotes/origin/*')
}
