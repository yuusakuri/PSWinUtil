function Install-WUClaudeCode {
    <#
    .SYNOPSIS
    Installs Claude Code with Windows Package Manager.

    .DESCRIPTION
    Installs the Anthropic.ClaudeCode package by delegating to Install-WUWingetPackage. The delegated command requires an exact package ID match and accepts the source and package agreements.

    .EXAMPLE
    Install-WUClaudeCode

    Installs Claude Code with Windows Package Manager.

    .INPUTS
    None

    .OUTPUTS
    None
    #>
    [Diagnostics.CodeAnalysis.SuppressMessageAttribute(
        'PSShouldProcess',
        '',
        Justification = 'Install-WUWingetPackage evaluates ShouldProcess for the delegated installation.'
    )]
    [CmdletBinding(SupportsShouldProcess = $true)]
    param()

    $shouldProcessParameters = Select-WUBoundParameter -BoundParameters $PSBoundParameters -Name 'WhatIf', 'Confirm'

    Install-WUWingetPackage -Id 'Anthropic.ClaudeCode' @shouldProcessParameters
}
