function Install-WUDotNetSdk {
    <#
    .SYNOPSIS
    Installs the .NET SDK for a selected major release with Windows Package Manager.

    .DESCRIPTION
    Installs the .NET SDK for a selected major release. The default package is Microsoft.DotNet.SDK.10, the current long-term support (LTS) release.

    .PARAMETER MajorVersion
    Specifies the .NET SDK major version. The default is 10. Specify an older major version only when a project requires it.

    .PARAMETER Version
    Specifies the exact SDK version within the selected major release. The default is the latest version offered by WinGet for that release.

    .EXAMPLE
    Install-WUDotNetSdk

    Installs the latest .NET 10 SDK offered by WinGet.

    .EXAMPLE
    Install-WUDotNetSdk -MajorVersion 10 -Version '10.0.100'

    Installs version 10.0.100 of the .NET SDK.

    .EXAMPLE
    Install-WUDotNetSdk -MajorVersion 8

    Installs the latest .NET 8 SDK offered by WinGet for a project that still targets .NET 8.
    #>
    [CmdletBinding(SupportsShouldProcess = $true)]
    param(
        [ValidateRange(5, 99)]
        [int]$MajorVersion = 10,

        [ValidateNotNullOrEmpty()]
        [string]$Version
    )

    $packageId = "Microsoft.DotNet.SDK.$MajorVersion"
    $target = if ($PSBoundParameters.ContainsKey('Version')) { "$packageId $Version" } else { $packageId }
    if (-not $PSCmdlet.ShouldProcess($target, 'Install .NET SDK')) {
        return
    }

    $parameters = Select-WUBoundParameter -BoundParameters $PSBoundParameters -Name 'Version'
    Install-WUWingetPackage -Id "Microsoft.DotNet.SDK.$MajorVersion" @parameters -WhatIf:$false -Confirm:$false -ErrorAction Stop
}
