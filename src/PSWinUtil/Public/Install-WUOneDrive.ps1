function Install-WUOneDrive {
    <#
    .SYNOPSIS
    Installs OneDrive with Windows Package Manager.

    .DESCRIPTION
    Installs the Microsoft.OneDrive package with an exact WinGet package ID match.

    .EXAMPLE
    Install-WUOneDrive

    Installs OneDrive with Windows Package Manager.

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
    Install-WUWingetPackage -Id 'Microsoft.OneDrive' @shouldProcessParameters
}
