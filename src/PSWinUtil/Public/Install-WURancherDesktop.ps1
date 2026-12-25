function Install-WURancherDesktop {
    <#
    .SYNOPSIS
    Installs Rancher Desktop with Windows Package Manager.

    .DESCRIPTION
    Installs the SUSE.RancherDesktop package with an exact WinGet package ID match.

    .EXAMPLE
    Install-WURancherDesktop

    Installs Rancher Desktop with Windows Package Manager.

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
    Install-WUWingetPackage -Id 'SUSE.RancherDesktop' @shouldProcessParameters
}
