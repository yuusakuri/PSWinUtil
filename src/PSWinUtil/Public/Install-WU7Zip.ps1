function Install-WU7Zip {
    <#
    .SYNOPSIS
    Installs 7-Zip with Windows Package Manager.

    .DESCRIPTION
    Installs the 7zip.7zip package with an exact WinGet package ID match.

    .EXAMPLE
    Install-WU7Zip

    Installs 7-Zip with Windows Package Manager.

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
    Install-WUWingetPackage -Id '7zip.7zip' @shouldProcessParameters
}
