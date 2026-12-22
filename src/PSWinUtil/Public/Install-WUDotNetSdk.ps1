function Install-WUDotNetSdk {
    <#
    .SYNOPSIS
    Installs the .NET SDK for a selected major release.

    .DESCRIPTION
    Installs the .NET SDK for a selected major release.

    .PARAMETER MajorVersion
    Specifies the .NET SDK major version.

    .EXAMPLE
    Install-WUDotNetSdk

    Installs the .NET SDK for a selected major release.
    #>
    [CmdletBinding(SupportsShouldProcess = $true)]
    param(
        [ValidateRange(5, 99)]
        [int]$MajorVersion = 10
    )

    if (-not $PSCmdlet.ShouldProcess('DotNetSdk', 'Installs the .NET SDK for a selected major release')) {
        return
    }

    Install-WUWingetPackage -Id "Microsoft.DotNet.SDK.$MajorVersion" -WhatIf:$false -Confirm:$false -ErrorAction Stop
}
