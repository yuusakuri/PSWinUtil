function Install-WUNodeJs {
    <#
    .SYNOPSIS
    Installs Node.js with Windows Package Manager.

    .DESCRIPTION
    Installs the OpenJS.NodeJS package with an exact WinGet package ID match. Version selects an exact release. PackageId can select a different WinGet package for another release line.

    .PARAMETER Version
    Specifies the exact package version. The default is the latest offered by WinGet.

    .PARAMETER PackageId
    Specifies an exact WinGet package ID for another release line.

    .EXAMPLE
    Install-WUNodeJs

    Installs Node.js with Windows Package Manager.

    .INPUTS
    None

    .OUTPUTS
    None
    #>
    [Diagnostics.CodeAnalysis.SuppressMessageAttribute(
        'PSShouldProcess',
        '',
        Justification = 'The delegated command evaluates ShouldProcess for the installation.'
    )]
    [Diagnostics.CodeAnalysis.SuppressMessageAttribute(
        'PSUseSingularNouns',
        '',
        Justification = 'The noun preserves the product name.'
    )]
    [CmdletBinding(SupportsShouldProcess = $true)]
    param(
        [ValidateNotNullOrEmpty()]
        [string]$Version,

        [ValidateNotNullOrEmpty()]
        [string]$PackageId = 'OpenJS.NodeJS'
    )

    $parameters = Select-WUBoundParameter -BoundParameters $PSBoundParameters -Name 'WhatIf', 'Confirm', 'Version'
    Install-WUWingetPackage -Id $PackageId @parameters
}
