function Install-WUChrome {
    <#
    .SYNOPSIS
    Installs Google Chrome with Windows Package Manager.

    .DESCRIPTION
    Installs the Google.Chrome package by delegating to Install-WUWingetPackage. The delegated command requires an exact package ID match and accepts the source and package agreements.

    .EXAMPLE
    Install-WUChrome

    Installs Google Chrome with Windows Package Manager.

    .INPUTS
    None

    .OUTPUTS
    None
    #>
    [Diagnostics.CodeAnalysis.SuppressMessageAttribute(
        'PSShouldProcess',
        '',
        Justification = 'Install-WUWingetPackage evaluates ShouldProcess for the delegated installation.'
    )]
    [CmdletBinding(SupportsShouldProcess = $true)]
    param()

    $shouldProcessParameters = Select-WUBoundParameter -BoundParameters $PSBoundParameters -Name 'WhatIf', 'Confirm'

    Install-WUWingetPackage -Id 'Google.Chrome' @shouldProcessParameters
}
