function Install-WUDotNetFrameworkDeveloperPack {
    <#
    .SYNOPSIS
    Installs Dot Net Framework Developer Pack with Windows Package Manager.

    .DESCRIPTION
    Installs the Microsoft.DotNet.Framework.DeveloperPack_4 package with an exact WinGet package ID match.

    .EXAMPLE
    Install-WUDotNetFrameworkDeveloperPack

    Installs Dot Net Framework Developer Pack with Windows Package Manager.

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
    [CmdletBinding(SupportsShouldProcess = $true)]
    param()

    $shouldProcessParameters = Select-WUBoundParameter -BoundParameters $PSBoundParameters -Name 'WhatIf', 'Confirm'
    Install-WUWingetPackage -Id 'Microsoft.DotNet.Framework.DeveloperPack_4' @shouldProcessParameters
}
