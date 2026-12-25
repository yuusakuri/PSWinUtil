function Install-WUAntigravityIde {
    <#
    .SYNOPSIS
    Installs Antigravity Ide with Windows Package Manager.

    .DESCRIPTION
    Installs the Google.AntigravityIDE package with an exact WinGet package ID match.

    .EXAMPLE
    Install-WUAntigravityIde

    Installs Antigravity Ide with Windows Package Manager.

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
    Install-WUWingetPackage -Id 'Google.AntigravityIDE' @shouldProcessParameters
}
