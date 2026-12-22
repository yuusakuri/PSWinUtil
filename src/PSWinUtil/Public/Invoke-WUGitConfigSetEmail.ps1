function Invoke-WUGitConfigSetEmail {
    <#
    .SYNOPSIS
    Sets the email address recorded in Git commits.

    .DESCRIPTION
    Sets the email address recorded in Git commits.

    .PARAMETER Email
    Specifies the email address.

    .PARAMETER Local
    Writes to the repository configuration.

    .PARAMETER Path
    Specifies the working directory.

    .EXAMPLE
    Invoke-WUGitConfigSetEmail -Email dev@example.com

    Sets the email address recorded in Git commits.
    #>
    [CmdletBinding(SupportsShouldProcess = $true)]
    param(
        [Parameter(Mandatory = $true)]
        [string]$Email,

        [switch]$Local,

        [ValidateNotNullOrEmpty()]
        [string]$Path = '.'
    )

    if (-not $PSCmdlet.ShouldProcess($Path, 'Sets the email address recorded in Git commits')) {
        return
    }

    $scope = if ($Local) { '--local' } else { '--global' }
    Invoke-WUGitCommand -Path $Path -ArgumentList @('config', $scope, '--replace-all', 'user.email', $Email)
}
