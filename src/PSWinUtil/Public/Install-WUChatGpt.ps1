function Install-WUChatGpt {
    <#
    .SYNOPSIS
    Installs ChatGPT with Windows Package Manager.

    .DESCRIPTION
    Installs the 9NT1R1C2HH7J package with an exact WinGet package ID match. Uses the Microsoft Store source.

    .EXAMPLE
    Install-WUChatGpt

    Installs ChatGPT with Windows Package Manager.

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

    $arguments = @('install', '--id', '9NT1R1C2HH7J', '--exact', '--source', 'msstore', '--accept-package-agreements', '--accept-source-agreements')
    $parameters = Select-WUBoundParameter -BoundParameters $PSBoundParameters -Name 'WhatIf', 'Confirm'
    Invoke-WUNativeCommand -Command 'winget.exe' -ArgumentList $arguments -ErrorAction Stop @parameters | Out-Null
}
