function Install-WUWebex {
    <#
    .SYNOPSIS
    Installs Webex with Windows Package Manager.

    .DESCRIPTION
    Installs the Cisco.Webex package with an exact WinGet package ID match.

    .EXAMPLE
    Install-WUWebex

    Installs Webex with Windows Package Manager.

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
    Install-WUWingetPackage -Id 'Cisco.Webex' @shouldProcessParameters
}
