function Install-WU7ZipPowerShellModule {
    <#
    .SYNOPSIS
    Installs 7Zip4Powershell from PowerShell Gallery.

    .DESCRIPTION
    Installs the 7Zip4Powershell module from PSGallery for the current user.

    .PARAMETER RequiredVersion
    Specifies an exact module version.

    .EXAMPLE
    Install-WU7ZipPowerShellModule

    Installs 7Zip4Powershell from PowerShell Gallery.

    .INPUTS
    None

    .OUTPUTS
    None
    #>
    [CmdletBinding(SupportsShouldProcess = $true)]
    param(
        [ValidateNotNullOrEmpty()]
        [string]$RequiredVersion
    )

    if (-not $PSCmdlet.ShouldProcess('7Zip4Powershell', 'Install PowerShell module from PSGallery')) {
        return
    }

    $parameters = @{
        Name = '7Zip4Powershell'
        Repository = 'PSGallery'
        Scope = 'CurrentUser'
        ErrorAction = 'Stop'
    }
    if ($PSBoundParameters.ContainsKey('RequiredVersion')) {
        $parameters.RequiredVersion = $RequiredVersion
    }
    Install-Module @parameters
}
