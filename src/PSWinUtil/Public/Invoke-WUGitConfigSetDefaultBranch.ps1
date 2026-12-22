function Invoke-WUGitConfigSetDefaultBranch {
    <#
    .SYNOPSIS
    Sets the default branch name for new Git repositories.

    .DESCRIPTION
    Sets the default branch name for new Git repositories.

    .PARAMETER Branch
    Specifies the Git branch name.

    .PARAMETER Local
    Writes to the repository configuration.

    .PARAMETER Path
    Specifies the working directory.

    .EXAMPLE
    Invoke-WUGitConfigSetDefaultBranch -Branch main

    Sets the default branch name for new Git repositories.
    #>
    [CmdletBinding(SupportsShouldProcess = $true)]
    param(
        [Parameter(Mandatory = $true)]
        [ValidatePattern('^[^-]')]
        [string]$Branch,

        [switch]$Local,

        [ValidateNotNullOrEmpty()]
        [string]$Path = '.'
    )

    if (-not $PSCmdlet.ShouldProcess($Path, 'Sets the default branch name for new Git repositories')) {
        return
    }

    $scope = if ($Local) { '--local' } else { '--global' }
    Invoke-WUGitCommand -Path $Path -ArgumentList @('config', $scope, '--replace-all', 'init.defaultBranch', $Branch)
}
