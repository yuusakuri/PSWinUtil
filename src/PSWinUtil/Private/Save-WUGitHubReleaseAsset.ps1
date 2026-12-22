function Save-WUGitHubReleaseAsset {
    [Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSUseShouldProcessForStateChangingFunctions', '', Justification = 'The calling installers confirm before downloading release assets.')]
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$Repository,

        [Parameter(Mandatory = $true)]
        [string]$NamePattern,

        [Parameter(Mandatory = $true)]
        [string]$LiteralPath
    )

    $release = Invoke-RestMethod -Uri "https://api.github.com/repos/$Repository/releases/latest" -UserAgent 'PSWinUtil' -ErrorAction Stop
    $assets = @($release.assets | Where-Object Name -Match $NamePattern)
    if ($assets.Count -ne 1 -or $assets[0].digest -notmatch '^sha256:([0-9a-fA-F]{64})$') {
        throw "A unique release asset with a SHA-256 digest was not found in $Repository."
    }
    $hash = $Matches[1]
    $uri = [uri]$assets[0].browser_download_url
    if ($uri.Scheme -ne 'https' -or $uri.Host -ne 'github.com') {
        throw 'The release asset must have a GitHub HTTPS download URL.'
    }
    Invoke-WUHttpFileDownload -Uri $uri -Path $LiteralPath -Confirm:$false -ErrorAction Stop | Out-Null
    if ((Get-FileHash -LiteralPath $LiteralPath -Algorithm SHA256 -ErrorAction Stop).Hash -ine $hash) {
        throw 'The GitHub download did not match its SHA-256 digest.'
    }
}
