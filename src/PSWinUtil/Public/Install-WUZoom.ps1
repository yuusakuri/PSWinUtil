function Install-WUZoom {
    <#
    .SYNOPSIS
    Installs Zoom with Windows Package Manager.

    .DESCRIPTION
    Installs the Zoom.Zoom package with an exact WinGet package ID match.

    .EXAMPLE
    Install-WUZoom

    Installs Zoom with Windows Package Manager.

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
    Install-WUWingetPackage -Id 'Zoom.Zoom' @shouldProcessParameters
}
