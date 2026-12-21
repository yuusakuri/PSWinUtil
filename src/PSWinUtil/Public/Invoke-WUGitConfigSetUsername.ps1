function Invoke-WUGitConfigSetUsername {
    <#
    .SYNOPSIS
    Sets the author name recorded in Git commits.
    #>
    [CmdletBinding(SupportsShouldProcess = $true)]
    param(
        [Parameter(Mandatory = $true)]
        [string]$Username,

        [switch]$Local,

        [ValidateNotNullOrEmpty()]
        [string]$Path = '.'
    )

    if (-not $PSCmdlet.ShouldProcess($Path, 'Sets the author name recorded in Git commits')) {
        return
    }

    $scope = if ($Local) { '--local' } else { '--global' }
    Invoke-WUGitCommand -Path $Path -ArgumentList @('config', $scope, '--replace-all', 'user.name', $Username)
}
