function Install-WUChromium {
    <#
    .SYNOPSIS
    Installs Chromium with Windows Package Manager.

    .DESCRIPTION
    Installs the eloston.ungoogled-chromium package with an exact WinGet package ID match.

    .EXAMPLE
    Install-WUChromium

    Installs Chromium with Windows Package Manager.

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
    Install-WUWingetPackage -Id 'eloston.ungoogled-chromium' @shouldProcessParameters
}
