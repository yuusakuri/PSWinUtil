function Install-WUPSScriptAnalyzer {
    <#
    .SYNOPSIS
    Installs PSScriptAnalyzer from PowerShell Gallery.

    .DESCRIPTION
    Installs the PSScriptAnalyzer module from PSGallery for the current user.

    .PARAMETER RequiredVersion
    Specifies an exact module version.

    .EXAMPLE
    Install-WUPSScriptAnalyzer

    Installs PSScriptAnalyzer from PowerShell Gallery.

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

    if (-not $PSCmdlet.ShouldProcess('PSScriptAnalyzer', 'Install PowerShell module from PSGallery')) {
        return
    }

    $parameters = @{
        Name = 'PSScriptAnalyzer'
        Repository = 'PSGallery'
        Scope = 'CurrentUser'
        ErrorAction = 'Stop'
    }
    if ($PSBoundParameters.ContainsKey('RequiredVersion')) {
        $parameters.RequiredVersion = $RequiredVersion
    }
    Install-Module @parameters
}
