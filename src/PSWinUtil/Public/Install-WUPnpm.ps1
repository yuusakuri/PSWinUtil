function Install-WUPnpm {
    <#
    .SYNOPSIS
    Installs pnpm with Windows Package Manager.

    .DESCRIPTION
    Installs the pnpm.pnpm package with an exact WinGet package ID match.

    .EXAMPLE
    Install-WUPnpm

    Installs pnpm with Windows Package Manager.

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
    Install-WUWingetPackage -Id 'pnpm.pnpm' @shouldProcessParameters
}
