function Install-WURevoUninstaller {
    <#
    .SYNOPSIS
    Installs Revo Uninstaller with Windows Package Manager.

    .DESCRIPTION
    Installs the RevoUninstaller.RevoUninstaller package with an exact WinGet package ID match.

    .EXAMPLE
    Install-WURevoUninstaller

    Installs Revo Uninstaller with Windows Package Manager.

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
    Install-WUWingetPackage -Id 'RevoUninstaller.RevoUninstaller' @shouldProcessParameters
}
