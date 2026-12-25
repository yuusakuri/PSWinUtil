function Install-WUTorBrowser {
    <#
    .SYNOPSIS
    Installs Tor Browser with Windows Package Manager.

    .DESCRIPTION
    Installs the TorProject.TorBrowser package with an exact WinGet package ID match.

    .EXAMPLE
    Install-WUTorBrowser

    Installs Tor Browser with Windows Package Manager.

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
    Install-WUWingetPackage -Id 'TorProject.TorBrowser' @shouldProcessParameters
}
