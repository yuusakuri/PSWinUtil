function Install-WUCrystalDiskMark {
    <#
    .SYNOPSIS
    Installs Crystal Disk Mark with Windows Package Manager.

    .DESCRIPTION
    Installs the CrystalDewWorld.CrystalDiskMark package with an exact WinGet package ID match.

    .EXAMPLE
    Install-WUCrystalDiskMark

    Installs Crystal Disk Mark with Windows Package Manager.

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
    Install-WUWingetPackage -Id 'CrystalDewWorld.CrystalDiskMark' @shouldProcessParameters
}
