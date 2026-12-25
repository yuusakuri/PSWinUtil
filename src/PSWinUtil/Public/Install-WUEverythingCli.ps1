function Install-WUEverythingCli {
    <#
    .SYNOPSIS
    Installs Everything Cli with Windows Package Manager.

    .DESCRIPTION
    Installs the voidtools.Everything.Cli package with an exact WinGet package ID match.

    .EXAMPLE
    Install-WUEverythingCli

    Installs Everything Cli with Windows Package Manager.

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
    Install-WUWingetPackage -Id 'voidtools.Everything.Cli' @shouldProcessParameters
}
