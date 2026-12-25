function Install-WUGoogleJapaneseInput {
    <#
    .SYNOPSIS
    Installs Google Japanese Input with Windows Package Manager.

    .DESCRIPTION
    Installs the Google.JapaneseIME package with an exact WinGet package ID match.

    .EXAMPLE
    Install-WUGoogleJapaneseInput

    Installs Google Japanese Input with Windows Package Manager.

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
    Install-WUWingetPackage -Id 'Google.JapaneseIME' @shouldProcessParameters
}
