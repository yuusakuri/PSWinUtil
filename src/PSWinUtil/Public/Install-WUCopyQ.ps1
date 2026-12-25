function Install-WUCopyQ {
    <#
    .SYNOPSIS
    Installs Copy Q with Windows Package Manager.

    .DESCRIPTION
    Installs the hluk.CopyQ package with an exact WinGet package ID match.

    .EXAMPLE
    Install-WUCopyQ

    Installs Copy Q with Windows Package Manager.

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
    Install-WUWingetPackage -Id 'hluk.CopyQ' @shouldProcessParameters
}
