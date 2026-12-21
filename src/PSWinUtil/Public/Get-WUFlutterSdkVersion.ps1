function Get-WUFlutterSdkVersion {
    <#
    .SYNOPSIS
    Lists versions of Flutter SDK for Windows.

    .DESCRIPTION
    Lists versions of Flutter SDK for Windows.

    .PARAMETER Channel
    Selects the Flutter stable or beta channel.

    .PARAMETER Architecture
    Selects the SDK architecture.

    .PARAMETER Latest
    Selects the latest available stable version or the current commit, depending on the command.

    .EXAMPLE
    Get-WUFlutterSdkVersion

    Lists versions of Flutter SDK for Windows.
    #>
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
        $releaseArchitecture = if ($release.dart_sdk_arch) { $release.dart_sdk_arch } else { 'x64' }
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
