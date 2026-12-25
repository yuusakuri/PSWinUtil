function Install-WUAdobeAcrobatReader {
    <#
    .SYNOPSIS
    Installs Adobe Acrobat Reader with Windows Package Manager.

    .DESCRIPTION
    Installs the Adobe.Acrobat.Reader.64-bit package with an exact WinGet package ID match.

    .EXAMPLE
    Install-WUAdobeAcrobatReader

    Installs Adobe Acrobat Reader with Windows Package Manager.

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
    Install-WUWingetPackage -Id 'Adobe.Acrobat.Reader.64-bit' @shouldProcessParameters
}
