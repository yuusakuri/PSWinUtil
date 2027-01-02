function Install-WU7ZipPowerShellModule {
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
