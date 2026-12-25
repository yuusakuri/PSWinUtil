function Install-WUFoobar2000EncoderPack {
    <#
    .SYNOPSIS
    Installs Foobar2000Encoder Pack with Windows Package Manager.

    .DESCRIPTION
    Installs the PeterPawlowski.foobar2000.EncoderPack package with an exact WinGet package ID match.

    .EXAMPLE
    Install-WUFoobar2000EncoderPack

    Installs Foobar2000Encoder Pack with Windows Package Manager.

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
    Install-WUWingetPackage -Id 'PeterPawlowski.foobar2000.EncoderPack' @shouldProcessParameters
}
