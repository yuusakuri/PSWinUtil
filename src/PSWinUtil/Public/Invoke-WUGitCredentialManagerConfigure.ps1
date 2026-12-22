function Invoke-WUGitCredentialManagerConfigure {
    <#
    .SYNOPSIS
    Configures Git Credential Manager.

    .DESCRIPTION
    Configures Git Credential Manager.

    .PARAMETER Path
    Specifies the working directory.

    .EXAMPLE
    Invoke-WUGitCredentialManagerConfigure

    Configures Git Credential Manager.
    #>
    [CmdletBinding(SupportsShouldProcess = $true)]
    param(
        [ValidateNotNullOrEmpty()]
        [string]$Path = '.'
    )

    if (-not $PSCmdlet.ShouldProcess($Path, 'Configures Git Credential Manager')) {
        return
    }

    Invoke-WUGitCommand -Path $Path -ArgumentList @('credential-manager', 'configure')
}
