function Get-WUGoVersion {
    <#
    .SYNOPSIS
    Lists installable versions of Go.

    .DESCRIPTION
    Lists installable versions of Go.

    .PARAMETER PackageId
    Specifies the official WinGet package identifier for the desired release line.

    .PARAMETER Latest
    Selects the latest available stable version or the current commit, depending on the command.

    .EXAMPLE
    Get-WUGoVersion

    Lists installable versions of Go.
    #>
    [CmdletBinding()]
    [OutputType([string])]
    param(
        [ValidateNotNullOrEmpty()]
        [string]$PackageId = 'GoLang.Go',

        [switch]$Latest
    )

    Get-WUWingetVersion -Id $PackageId -Latest:$Latest
}
