function Install-WUFlowLauncher {
    <#
    .SYNOPSIS
    Installs Flow Launcher with Windows Package Manager.

    .DESCRIPTION
    Installs the latest available Flow Launcher package using its exact WinGet package ID.

    .EXAMPLE
    Install-WUFlowLauncher

    Installs Flow Launcher with Windows Package Manager.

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

    Install-WUWingetPackage -Id 'Flow-Launcher.Flow-Launcher' @shouldProcessParameters
}
