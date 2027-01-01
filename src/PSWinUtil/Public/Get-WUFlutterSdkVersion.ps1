function Get-WUFlutterSdkVersion {
    [CmdletBinding()]
    [OutputType([string])]
    param(
        [ValidateSet('stable', 'beta')]
        [string]$Channel = 'stable',

        [ValidateSet('x64', 'arm64')]
        [string]$Architecture = 'x64',

        [switch]$Latest
    )

    $index = Invoke-RestMethod -Uri 'https://storage.googleapis.com/flutter_infra_release/releases/releases_windows.json' -ErrorAction Stop
    $versions = foreach ($release in $index.releases) {
        $releaseArchitecture = Get-WUFlutterReleaseArchitecture -Release $release
        if ($release.channel -eq $Channel -and $releaseArchitecture -eq $Architecture) {
            $release.version
        }
    }
    if ($Latest) {
        $versions | Select-Object -First 1
        return
    }
    $versions | Select-Object -Unique
}
