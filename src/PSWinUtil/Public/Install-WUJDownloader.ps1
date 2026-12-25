function Install-WUJDownloader {
    <#
    .SYNOPSIS
    Installs JDownloader with Windows Package Manager.

    .DESCRIPTION
    Installs the AppWork.JDownloader package with an exact WinGet package ID match.

    .EXAMPLE
    Install-WUJDownloader

    Installs JDownloader with Windows Package Manager.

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
    Install-WUWingetPackage -Id 'AppWork.JDownloader' @shouldProcessParameters
}
