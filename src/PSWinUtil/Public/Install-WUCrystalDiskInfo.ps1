function Install-WUCrystalDiskInfo {
    <#
    .SYNOPSIS
    Installs Crystal Disk Info with Windows Package Manager.

    .DESCRIPTION
    Installs the CrystalDewWorld.CrystalDiskInfo package with an exact WinGet package ID match.

    .EXAMPLE
    Install-WUCrystalDiskInfo

    Installs Crystal Disk Info with Windows Package Manager.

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
    Install-WUWingetPackage -Id 'CrystalDewWorld.CrystalDiskInfo' @shouldProcessParameters
}
