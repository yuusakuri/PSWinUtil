function Get-WUAndroidSdkPlatformVersion {
    <#
    .SYNOPSIS
    Lists stable Android SDK Platform versions.
    #>
    [CmdletBinding()]
    [OutputType([string])]
    param(
        [switch]$Latest
    )

    Get-WUAndroidSdkPackageVersion -Component Platform -Latest:$Latest
}
