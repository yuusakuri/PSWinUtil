function Get-WUAndroidSdkPlatformVersion {
    <#
    .SYNOPSIS
    Lists stable Android SDK Platform versions.

    .DESCRIPTION
    Lists stable Android SDK Platform versions.

    .PARAMETER Latest
    Selects the latest available stable version or the current commit, depending on the command.

    .EXAMPLE
    Get-WUAndroidSdkPlatformVersion

    Lists stable Android SDK Platform versions.
    #>
    [CmdletBinding()]
    [OutputType([string])]
    param(
        [switch]$Latest
    )

    Get-WUAndroidSdkPackageVersion -Component Platform -Latest:$Latest
}
