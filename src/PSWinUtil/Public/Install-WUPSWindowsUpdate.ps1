function Install-WUPSWindowsUpdate {
    <#
    .SYNOPSIS
    Installs PSWindowsUpdate from PowerShell Gallery.

    .DESCRIPTION
    Installs the PSWindowsUpdate module from PSGallery for the current user.

    .PARAMETER RequiredVersion
    Specifies an exact module version.

    .EXAMPLE
    Install-WUPSWindowsUpdate

    Installs PSWindowsUpdate from PowerShell Gallery.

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

    if (-not $PSCmdlet.ShouldProcess('PSWindowsUpdate', 'Install PowerShell module from PSGallery')) {
        return
    }

    $parameters = @{
        Name = 'PSWindowsUpdate'
        Repository = 'PSGallery'
        Scope = 'CurrentUser'
        ErrorAction = 'Stop'
    }
    if ($PSBoundParameters.ContainsKey('RequiredVersion')) {
        $parameters.RequiredVersion = $RequiredVersion
    }
    Install-Module @parameters
}
