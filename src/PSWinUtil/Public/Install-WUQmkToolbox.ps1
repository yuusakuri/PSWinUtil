function Install-WUQmkToolbox {
    <#
    .SYNOPSIS
    Installs QMK Toolbox with Windows Package Manager.

    .DESCRIPTION
    Installs the QMK.QMKToolbox package with an exact WinGet package ID match.

    .EXAMPLE
    Install-WUQmkToolbox

    Installs QMK Toolbox with Windows Package Manager.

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
    Install-WUWingetPackage -Id 'QMK.QMKToolbox' @shouldProcessParameters
}
