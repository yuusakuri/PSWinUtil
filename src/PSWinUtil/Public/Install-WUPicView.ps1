function Install-WUPicView {
    <#
    .SYNOPSIS
    Installs the PicView image viewer.

    .DESCRIPTION
    Installs the PicView image viewer.

    .EXAMPLE
    Install-WUPicView

    Installs the PicView image viewer.
    #>
    [Diagnostics.CodeAnalysis.SuppressMessageAttribute(
        'PSShouldProcess',
        '',
        Justification = 'Install-WUWingetPackage evaluates ShouldProcess for the delegated installation.'
    )]
    [CmdletBinding(SupportsShouldProcess = $true)]
    param()

    $shouldProcessParameters = Select-WUBoundParameter -BoundParameters $PSBoundParameters -Name 'WhatIf', 'Confirm'

    Install-WUWingetPackage -Id 'Ruben2776.PicView' @shouldProcessParameters
}
