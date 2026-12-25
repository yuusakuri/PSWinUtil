function Install-WUMpvNet {
    <#
    .SYNOPSIS
    Installs mpv.net with Windows Package Manager.

    .DESCRIPTION
    Installs the mpv.net package with an exact WinGet package ID match.

    .EXAMPLE
    Install-WUMpvNet

    Installs mpv.net with Windows Package Manager.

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
    Install-WUWingetPackage -Id 'mpv.net' @shouldProcessParameters
}
