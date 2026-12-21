function Invoke-WUGitConfigEnablePruneFetch {
    <#
    .SYNOPSIS
    Enables automatic pruning of stale remote-tracking refs.

    .DESCRIPTION
    Enables automatic pruning of stale remote-tracking refs.

    .PARAMETER Local
    Writes to the repository configuration.

    .PARAMETER Path
    Specifies the working directory.

    .EXAMPLE
    Invoke-WUGitConfigEnablePruneFetch

    Enables automatic pruning of stale remote-tracking refs.
    #>
    [CmdletBinding(SupportsShouldProcess = $true)]
    param(
        [switch]$Local,

        [ValidateNotNullOrEmpty()]
        [string]$Path = '.'
    )

    if (-not $PSCmdlet.ShouldProcess($Path, 'Enables automatic pruning of stale remote-tracking refs')) {
        return
    }

    $scope = if ($Local) { '--local' } else { '--global' }
    Invoke-WUGitCommand -Path $Path -ArgumentList @('config', $scope, '--replace-all', 'fetch.prune', 'true')
}
