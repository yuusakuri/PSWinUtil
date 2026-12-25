function Install-WUNordVpn {
    <#
    .SYNOPSIS
    Installs Nord Vpn with Windows Package Manager.

    .DESCRIPTION
    Installs the NordSecurity.NordVPN package with an exact WinGet package ID match.

    .EXAMPLE
    Install-WUNordVpn

    Installs Nord Vpn with Windows Package Manager.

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
    Install-WUWingetPackage -Id 'NordSecurity.NordVPN' @shouldProcessParameters
}
