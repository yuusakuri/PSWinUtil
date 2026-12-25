function Install-WURipgrep {
    <#
    .SYNOPSIS
    Installs Ripgrep with Windows Package Manager.

    .DESCRIPTION
    Installs the BurntSushi.ripgrep.MSVC package with an exact WinGet package ID match.

    .EXAMPLE
    Install-WURipgrep

    Installs Ripgrep with Windows Package Manager.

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
    Install-WUWingetPackage -Id 'BurntSushi.ripgrep.MSVC' @shouldProcessParameters
}
