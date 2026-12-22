function Get-WUNodeJsVersion {
    <#
    .SYNOPSIS
    Lists installable versions of Node.js LTS.

    .DESCRIPTION
    Lists installable versions of Node.js LTS.

    .PARAMETER PackageId
    Specifies the official WinGet package identifier for the desired release line.

    .PARAMETER Latest
    Selects the latest available stable version or the current commit, depending on the command.

    .EXAMPLE
    Get-WUNodeJsVersion

    Lists installable versions of Node.js LTS.
    #>
    [Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSUseSingularNouns', '', Justification = 'Node.js is the product name.')]
    [CmdletBinding()]
    [OutputType([string])]
    param(
        [ValidateNotNullOrEmpty()]
        [string]$PackageId = 'OpenJS.NodeJS.LTS',

        [switch]$Latest
    )

    Get-WUWingetVersion -Id $PackageId -Latest:$Latest
}
