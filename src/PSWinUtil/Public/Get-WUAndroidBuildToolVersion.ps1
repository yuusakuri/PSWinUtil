function Get-WUAndroidBuildToolVersion {
    <#
    .SYNOPSIS
    Lists stable Android SDK Build Tools versions.

    .DESCRIPTION
    Lists stable Android SDK Build Tools versions.

    .PARAMETER Latest
    Selects the latest available stable version or the current commit, depending on the command.

    .EXAMPLE
    Get-WUAndroidBuildToolVersion

    Lists stable Android SDK Build Tools versions.
    #>
    [CmdletBinding()]
    [OutputType([string])]
    param(
        [switch]$Latest
    )

    Get-WUAndroidSdkPackageVersion -Component BuildTools -Latest:$Latest
}
