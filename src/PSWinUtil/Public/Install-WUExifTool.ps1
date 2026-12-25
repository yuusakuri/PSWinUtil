function Install-WUExifTool {
    <#
    .SYNOPSIS
    Installs Exif Tool with Windows Package Manager.

    .DESCRIPTION
    Installs the OliverBetz.ExifTool package with an exact WinGet package ID match.

    .EXAMPLE
    Install-WUExifTool

    Installs Exif Tool with Windows Package Manager.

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
    Install-WUWingetPackage -Id 'OliverBetz.ExifTool' @shouldProcessParameters
}
