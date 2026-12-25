function Install-WUObsStudio {
    <#
    .SYNOPSIS
    Installs OBS Studio with Windows Package Manager.

    .DESCRIPTION
    Installs the OBSProject.OBSStudio package with an exact WinGet package ID match.

    .EXAMPLE
    Install-WUObsStudio

    Installs OBS Studio with Windows Package Manager.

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
    Install-WUWingetPackage -Id 'OBSProject.OBSStudio' @shouldProcessParameters
}
