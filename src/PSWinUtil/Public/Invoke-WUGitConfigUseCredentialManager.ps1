function Invoke-WUGitConfigUseCredentialManager {
    <#
    .SYNOPSIS
    Selects Git Credential Manager as the global Git credential helper.

    .DESCRIPTION
    Selects Git Credential Manager as the global Git credential helper.

    .PARAMETER Local
    Writes to the repository configuration.

    .PARAMETER Path
    Specifies the working directory.

    .EXAMPLE
    Invoke-WUGitConfigUseCredentialManager

    Selects Git Credential Manager as the global Git credential helper.
    #>
    [CmdletBinding(SupportsShouldProcess = $true)]
    param(
        [switch]$Local,

        [ValidateNotNullOrEmpty()]
        [string]$Path = '.'
    )

    if (-not $PSCmdlet.ShouldProcess($Path, 'Selects Git Credential Manager as the global Git credential helper')) {
        return
    }

    $scope = if ($Local) { '--local' } else { '--global' }
    Invoke-WUGitCommand -Path $Path -ArgumentList @('config', $scope, '--replace-all', 'credential.helper', 'manager')
}
