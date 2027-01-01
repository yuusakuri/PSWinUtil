function Get-WUAndroidSdkPlatformVersion {
    [CmdletBinding()]
    [OutputType([string])]
    param(
        [switch]$Latest
    )

    Get-WUAndroidSdkPackageVersion -Component Platform -Latest:$Latest
}
