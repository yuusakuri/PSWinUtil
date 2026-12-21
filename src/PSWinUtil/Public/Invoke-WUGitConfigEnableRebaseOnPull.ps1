function Invoke-WUGitConfigEnableRebaseOnPull {
    <#
    .SYNOPSIS
    Enables rebase when Git pulls upstream changes.
    #>
    [CmdletBinding(SupportsShouldProcess = $true)]
    param(
        [switch]$Local,

        [ValidateNotNullOrEmpty()]
        [string]$Path = '.'
    )

    if (-not $PSCmdlet.ShouldProcess($Path, 'Enables rebase when Git pulls upstream changes')) {
        return
    }

    $scope = if ($Local) { '--local' } else { '--global' }
    Invoke-WUGitCommand -Path $Path -ArgumentList @('config', $scope, '--replace-all', 'pull.rebase', 'true')
}
