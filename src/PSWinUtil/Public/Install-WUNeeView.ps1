function Install-WUNeeView {
    <#
    .SYNOPSIS
    Installs NeeView with Windows Package Manager.

    .DESCRIPTION
    Installs the latest available NeeView package using its exact WinGet package ID.

    .EXAMPLE
    Install-WUNeeView

    Installs NeeView with Windows Package Manager.

    .INPUTS
    None

    .OUTPUTS
    None
    #>
    [Diagnostics.CodeAnalysis.SuppressMessageAttribute(
        'PSShouldProcess',
        '',
        Justification = 'Install-WUWingetPackage evaluates ShouldProcess for the delegated installation.'
    )]
    [CmdletBinding(SupportsShouldProcess = $true)]
    param()

    $shouldProcessParameters = Select-WUBoundParameter -BoundParameters $PSBoundParameters -Name 'WhatIf', 'Confirm'

    Install-WUWingetPackage -Id 'neelabo.NeeView' @shouldProcessParameters
}
