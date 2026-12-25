function Install-WUKLiteCodecPack {
    <#
    .SYNOPSIS
    Installs KLite Codec Pack with Windows Package Manager.

    .DESCRIPTION
    Installs the CodecGuide.K-LiteCodecPack.Mega package with an exact WinGet package ID match.

    .EXAMPLE
    Install-WUKLiteCodecPack

    Installs KLite Codec Pack with Windows Package Manager.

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
    Install-WUWingetPackage -Id 'CodecGuide.K-LiteCodecPack.Mega' @shouldProcessParameters
}
