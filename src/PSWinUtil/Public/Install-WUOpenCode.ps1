function Install-WUOpenCode {
    <#
    .SYNOPSIS
    Installs OpenCode with Windows Package Manager.

    .DESCRIPTION
    Installs the Anomaly.OpenCode package with an exact WinGet package ID match.

    .EXAMPLE
    Install-WUOpenCode

    Installs OpenCode with Windows Package Manager.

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
    Install-WUWingetPackage -Id 'Anomaly.OpenCode' @shouldProcessParameters
}
