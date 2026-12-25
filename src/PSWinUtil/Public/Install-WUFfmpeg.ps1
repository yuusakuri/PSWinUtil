function Install-WUFfmpeg {
    <#
    .SYNOPSIS
    Installs FFmpeg with Windows Package Manager.

    .DESCRIPTION
    Installs the Gyan.FFmpeg package with an exact WinGet package ID match.

    .EXAMPLE
    Install-WUFfmpeg

    Installs FFmpeg with Windows Package Manager.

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
    Install-WUWingetPackage -Id 'Gyan.FFmpeg' @shouldProcessParameters
}
