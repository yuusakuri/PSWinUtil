function Install-WUWinRar {
    <#
    .SYNOPSIS
    Installs Win Rar with Windows Package Manager.

    .DESCRIPTION
    Installs the RARLab.WinRAR package with an exact WinGet package ID match.

    .EXAMPLE
    Install-WUWinRar

    Installs Win Rar with Windows Package Manager.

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
    Install-WUWingetPackage -Id 'RARLab.WinRAR' @shouldProcessParameters
}
