function Install-WUTortoiseSvn {
    <#
    .SYNOPSIS
    Installs Tortoise Svn with Windows Package Manager.

    .DESCRIPTION
    Installs the TortoiseSVN.TortoiseSVN package with an exact WinGet package ID match.

    .EXAMPLE
    Install-WUTortoiseSvn

    Installs Tortoise Svn with Windows Package Manager.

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
    Install-WUWingetPackage -Id 'TortoiseSVN.TortoiseSVN' @shouldProcessParameters
}
