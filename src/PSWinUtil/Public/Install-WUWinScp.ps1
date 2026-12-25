function Install-WUWinScp {
    <#
    .SYNOPSIS
    Installs WinSCP with Windows Package Manager.

    .DESCRIPTION
    Installs the WinSCP.WinSCP package with an exact WinGet package ID match.

    .EXAMPLE
    Install-WUWinScp

    Installs WinSCP with Windows Package Manager.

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
    Install-WUWingetPackage -Id 'WinSCP.WinSCP' @shouldProcessParameters
}
