function Install-WUWireshark {
    <#
    .SYNOPSIS
    Installs Wireshark with Windows Package Manager.

    .DESCRIPTION
    Installs the WiresharkFoundation.Wireshark package with an exact WinGet package ID match.

    .EXAMPLE
    Install-WUWireshark

    Installs Wireshark with Windows Package Manager.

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
    Install-WUWingetPackage -Id 'WiresharkFoundation.Wireshark' @shouldProcessParameters
}
