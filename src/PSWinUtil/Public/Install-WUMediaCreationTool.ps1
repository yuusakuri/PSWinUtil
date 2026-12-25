function Install-WUMediaCreationTool {
    <#
    .SYNOPSIS
    Installs Media Creation Tool with Windows Package Manager.

    .DESCRIPTION
    Installs the Microsoft.MediaCreationTool package with an exact WinGet package ID match.

    .EXAMPLE
    Install-WUMediaCreationTool

    Installs Media Creation Tool with Windows Package Manager.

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
    Install-WUWingetPackage -Id 'Microsoft.MediaCreationTool' @shouldProcessParameters
}
