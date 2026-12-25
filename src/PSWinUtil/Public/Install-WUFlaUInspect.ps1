function Install-WUFlaUInspect {
    <#
    .SYNOPSIS
    Installs FlaUInspect with Windows Package Manager.

    .DESCRIPTION
    Installs the FlaUI.FlaUInspect package with an exact WinGet package ID match.

    .EXAMPLE
    Install-WUFlaUInspect

    Installs FlaUInspect with Windows Package Manager.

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
    Install-WUWingetPackage -Id 'FlaUI.FlaUInspect' @shouldProcessParameters
}
