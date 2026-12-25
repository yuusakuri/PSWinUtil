function Install-WUExpressVpn {
    <#
    .SYNOPSIS
    Installs Express Vpn with Windows Package Manager.

    .DESCRIPTION
    Installs the ExpressVPN.ExpressVPN package with an exact WinGet package ID match.

    .EXAMPLE
    Install-WUExpressVpn

    Installs Express Vpn with Windows Package Manager.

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
    Install-WUWingetPackage -Id 'ExpressVPN.ExpressVPN' @shouldProcessParameters
}
