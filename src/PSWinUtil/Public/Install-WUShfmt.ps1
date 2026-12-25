function Install-WUShfmt {
    <#
    .SYNOPSIS
    Installs Shfmt with Windows Package Manager.

    .DESCRIPTION
    Installs the mvdan.shfmt package with an exact WinGet package ID match.

    .EXAMPLE
    Install-WUShfmt

    Installs Shfmt with Windows Package Manager.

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
    Install-WUWingetPackage -Id 'mvdan.shfmt' @shouldProcessParameters
}
