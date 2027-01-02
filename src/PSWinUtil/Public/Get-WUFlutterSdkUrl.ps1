function Get-WUFlutterSdkUrl {
    [CmdletBinding()]
    [OutputType([string])]
    param(
        [Parameter(
            Position = 0,
            ValueFromPipeline = $true,
            ValueFromPipelineByPropertyName = $true
        )]
        [AllowEmptyString()]
        [string]$Version,

        [Parameter()]
        [ValidateSet('stable', 'beta')]
        [string]$Channel = 'stable',

        [Parameter()]
        [ValidateSet('x64', 'arm64')]
        [string]$Architecture = $(Format-FlutterSystemArchitectureString -Architecture (Get-SystemArchitecture))
    )

    process {
        $release = Get-WUFlutterSdkRelease -Version $Version -Channel $Channel -Architecture $Architecture
        $release.Uri.AbsoluteUri
    }
}
