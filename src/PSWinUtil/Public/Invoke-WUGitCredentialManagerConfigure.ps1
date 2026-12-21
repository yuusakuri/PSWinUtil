function Invoke-WUGitCredentialManagerConfigure {
    <#
    .SYNOPSIS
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
