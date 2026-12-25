function Install-WUGmic {
    <#
    .SYNOPSIS
    Installs the G-MIC plug-in for GIMP.

    .DESCRIPTION
    Installs the G-MIC plug-in for GIMP.

    .EXAMPLE
    Install-WUGmic

    Installs the G-MIC plug-in for GIMP.
    #>
    [Diagnostics.CodeAnalysis.SuppressMessageAttribute(
        'PSShouldProcess',
        '',
        Justification = 'Install-WUWingetPackage evaluates ShouldProcess for the delegated installation.'
    )]
    [CmdletBinding(SupportsShouldProcess = $true)]
    param()

    $shouldProcessParameters = Select-WUBoundParameter -BoundParameters $PSBoundParameters -Name 'WhatIf', 'Confirm'

    Install-WUWingetPackage -Id 'GreycLab.GMIC-Qt.GIMP' @shouldProcessParameters
}
