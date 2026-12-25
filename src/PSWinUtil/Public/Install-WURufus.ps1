function Install-WURufus {
    <#
    .SYNOPSIS
    Installs Rufus with Windows Package Manager.

    .DESCRIPTION
    Installs the Rufus.Rufus package with an exact WinGet package ID match.

    .EXAMPLE
    Install-WURufus

    Installs Rufus with Windows Package Manager.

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
    [Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSUseSingularNouns', '', Justification = 'Rufus is the product name.')]
    [CmdletBinding(SupportsShouldProcess = $true)]
    param()

    $shouldProcessParameters = Select-WUBoundParameter -BoundParameters $PSBoundParameters -Name 'WhatIf', 'Confirm'
    Install-WUWingetPackage -Id 'Rufus.Rufus' @shouldProcessParameters
}
