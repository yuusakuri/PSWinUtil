function Install-WUImageMagick {
    <#
    .SYNOPSIS
    Installs ImageMagick with Windows Package Manager.

    .DESCRIPTION
    Installs the ImageMagick.ImageMagick package with an exact WinGet package ID match.

    .EXAMPLE
    Install-WUImageMagick

    Installs ImageMagick with Windows Package Manager.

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
    Install-WUWingetPackage -Id 'ImageMagick.ImageMagick' @shouldProcessParameters
}
