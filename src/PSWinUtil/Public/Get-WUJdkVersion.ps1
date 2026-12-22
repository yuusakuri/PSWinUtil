function Get-WUJdkVersion {
    <#
    .SYNOPSIS
    Lists installable versions of Eclipse Temurin JDK.

    .DESCRIPTION
    Lists installable versions of Eclipse Temurin JDK.

    .PARAMETER PackageId
    Specifies the official WinGet package identifier for the desired release line.

    .PARAMETER Latest
    Selects the latest available stable version or the current commit, depending on the command.

    .EXAMPLE
    Get-WUJdkVersion

    Lists installable versions of Eclipse Temurin JDK.
    #>
    [CmdletBinding()]
    [OutputType([string])]
    param(
        [ValidateNotNullOrEmpty()]
        [string]$PackageId = 'EclipseAdoptium.Temurin.25.JDK',

        [switch]$Latest
    )

    Get-WUWingetVersion -Id $PackageId -Latest:$Latest
}
