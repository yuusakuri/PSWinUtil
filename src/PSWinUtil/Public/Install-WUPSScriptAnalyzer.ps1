function Install-WUPSScriptAnalyzer {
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
