function Get-WUAndroidBuildToolVersion {
    <#
    .SYNOPSIS
    Lists stable Android SDK Build Tools versions.
    #>
    [CmdletBinding()]
    [OutputType([string])]
    param(
        [switch]$Latest
    )

    Get-WUAndroidSdkPackageVersion -Component BuildTools -Latest:$Latest
}
