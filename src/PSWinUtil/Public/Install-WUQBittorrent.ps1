function Install-WUQBittorrent {
    <#
    .SYNOPSIS
    Installs qBittorrent with Windows Package Manager.

    .DESCRIPTION
    Installs the qBittorrent.qBittorrent package with an exact WinGet package ID match.

    .EXAMPLE
    Install-WUQBittorrent

    Installs qBittorrent with Windows Package Manager.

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
    Install-WUWingetPackage -Id 'qBittorrent.qBittorrent' @shouldProcessParameters
}
