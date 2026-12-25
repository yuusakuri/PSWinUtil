function Install-WUPhraseExpress {
    <#
    .SYNOPSIS
    Installs Phrase Express with Windows Package Manager.

    .DESCRIPTION
    Installs the BartelsMedia.PhraseExpress package with an exact WinGet package ID match.

    .EXAMPLE
    Install-WUPhraseExpress

    Installs Phrase Express with Windows Package Manager.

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
    Install-WUWingetPackage -Id 'BartelsMedia.PhraseExpress' @shouldProcessParameters
}
