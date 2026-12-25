function Install-WUAria2 {
    <#
    .SYNOPSIS
    Installs Aria2 with Windows Package Manager.

    .DESCRIPTION
    Installs the aria2.aria2 package with an exact WinGet package ID match.

    .EXAMPLE
    Install-WUAria2

    Installs Aria2 with Windows Package Manager.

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
    Install-WUWingetPackage -Id 'aria2.aria2' @shouldProcessParameters
}
