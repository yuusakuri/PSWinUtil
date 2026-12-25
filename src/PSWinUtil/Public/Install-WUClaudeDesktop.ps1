function Install-WUClaudeDesktop {
    <#
    .SYNOPSIS
    Installs Claude Desktop with Windows Package Manager.

    .DESCRIPTION
    Installs the Anthropic.Claude package with an exact WinGet package ID match.

    .EXAMPLE
    Install-WUClaudeDesktop

    Installs Claude Desktop with Windows Package Manager.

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
    Install-WUWingetPackage -Id 'Anthropic.Claude' @shouldProcessParameters
}
