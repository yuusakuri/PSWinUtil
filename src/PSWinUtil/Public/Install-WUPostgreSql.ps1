function Install-WUPostgreSql {
    <#
    .SYNOPSIS
    Installs PostgreSQL with Windows Package Manager.

    .DESCRIPTION
    Installs the PostgreSQL.PostgreSQL.18 package with an exact WinGet package ID match. Version selects an exact release. PackageId can select a different WinGet package for another release line.

    .PARAMETER Version
    Specifies the exact package version. The default is the latest offered by WinGet.

    .PARAMETER PackageId
    Specifies an exact WinGet package ID for another release line.

    .EXAMPLE
    Install-WUPostgreSql

    Installs PostgreSQL with Windows Package Manager.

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
    param(
        [ValidateNotNullOrEmpty()]
        [string]$Version,

        [ValidateNotNullOrEmpty()]
        [string]$PackageId = 'PostgreSQL.PostgreSQL.18'
    )

    $parameters = Select-WUBoundParameter -BoundParameters $PSBoundParameters -Name 'WhatIf', 'Confirm', 'Version'
    Install-WUWingetPackage -Id $PackageId @parameters
}
