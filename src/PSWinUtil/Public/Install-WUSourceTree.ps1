function Install-WUSourceTree {
    <#
    .SYNOPSIS
    Installs Source Tree with Windows Package Manager.

    .DESCRIPTION
    Installs the Atlassian.Sourcetree package with an exact WinGet package ID match.

    .EXAMPLE
    Install-WUSourceTree

    Installs Source Tree with Windows Package Manager.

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
    Install-WUWingetPackage -Id 'Atlassian.Sourcetree' @shouldProcessParameters
}
