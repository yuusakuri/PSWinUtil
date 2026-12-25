function Install-WUAutoruns {
    <#
    .SYNOPSIS
    Installs Autoruns with Windows Package Manager.

    .DESCRIPTION
    Installs the Microsoft.Sysinternals.Autoruns package with an exact WinGet package ID match.

    .EXAMPLE
    Install-WUAutoruns

    Installs Autoruns with Windows Package Manager.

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
    [Diagnostics.CodeAnalysis.SuppressMessageAttribute(
        'PSUseSingularNouns',
        '',
        Justification = 'The noun preserves the product name.'
    )]
    [CmdletBinding(SupportsShouldProcess = $true)]
    param()

    $shouldProcessParameters = Select-WUBoundParameter -BoundParameters $PSBoundParameters -Name 'WhatIf', 'Confirm'
    Install-WUWingetPackage -Id 'Microsoft.Sysinternals.Autoruns' @shouldProcessParameters
}
