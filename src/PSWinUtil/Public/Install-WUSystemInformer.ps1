function Install-WUSystemInformer {
    <#
    .SYNOPSIS
    Installs System Informer with Windows Package Manager.

    .DESCRIPTION
    Installs the WinsiderSS.SystemInformer package with an exact WinGet package ID match.

    .EXAMPLE
    Install-WUSystemInformer

    Installs System Informer with Windows Package Manager.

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
    Install-WUWingetPackage -Id 'WinsiderSS.SystemInformer' @shouldProcessParameters
}
