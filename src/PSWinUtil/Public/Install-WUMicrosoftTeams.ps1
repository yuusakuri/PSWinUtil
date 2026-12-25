function Install-WUMicrosoftTeams {
    <#
    .SYNOPSIS
    Installs Microsoft Teams with Windows Package Manager.

    .DESCRIPTION
    Installs the Microsoft.Teams package with an exact WinGet package ID match.

    .EXAMPLE
    Install-WUMicrosoftTeams

    Installs Microsoft Teams with Windows Package Manager.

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
    [Diagnostics.CodeAnalysis.SuppressMessageAttribute(
        'PSUseSingularNouns',
        '',
        Justification = 'The noun preserves the product name.'
    )]
    [CmdletBinding(SupportsShouldProcess = $true)]
    param()

    $shouldProcessParameters = Select-WUBoundParameter -BoundParameters $PSBoundParameters -Name 'WhatIf', 'Confirm'
    Install-WUWingetPackage -Id 'Microsoft.Teams' @shouldProcessParameters
}
