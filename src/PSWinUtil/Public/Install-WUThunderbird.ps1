function Install-WUThunderbird {
    <#
    .SYNOPSIS
    Installs Thunderbird with Windows Package Manager.

    .DESCRIPTION
    Installs the Mozilla.Thunderbird package with an exact WinGet package ID match.

    .EXAMPLE
    Install-WUThunderbird

    Installs Thunderbird with Windows Package Manager.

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
    Install-WUWingetPackage -Id 'Mozilla.Thunderbird' @shouldProcessParameters
}
