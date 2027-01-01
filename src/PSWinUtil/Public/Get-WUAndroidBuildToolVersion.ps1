function Get-WUAndroidBuildToolVersion {
    [CmdletBinding()]
    [OutputType([string])]
    param(
        [switch]$Latest
    )

    Get-WUAndroidSdkPackageVersion -Component BuildTools -Latest:$Latest
}
