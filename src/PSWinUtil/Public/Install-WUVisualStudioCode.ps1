function Install-WUVisualStudioCode {
    <#
    .SYNOPSIS
    Installs Visual Studio Code with Windows Package Manager.

    .DESCRIPTION
    Installs the Microsoft.VisualStudioCode package with an exact WinGet package ID match.

    .EXAMPLE
    Install-WUVisualStudioCode

    Installs Visual Studio Code with Windows Package Manager.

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
    Install-WUWingetPackage -Id 'Microsoft.VisualStudioCode' @shouldProcessParameters
}
