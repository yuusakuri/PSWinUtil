function Install-WUDropbox {
    <#
    .SYNOPSIS
    Installs Dropbox with Windows Package Manager.

    .DESCRIPTION
    Installs the Dropbox.Dropbox package with an exact WinGet package ID match.

    .EXAMPLE
    Install-WUDropbox

    Installs Dropbox with Windows Package Manager.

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
    Install-WUWingetPackage -Id 'Dropbox.Dropbox' @shouldProcessParameters
}
