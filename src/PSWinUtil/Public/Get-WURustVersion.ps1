function Get-WURustVersion {
    [CmdletBinding()]
    [OutputType([string])]
    param(
        [switch]$Latest
    )

    if ($Latest) {
        $release = Invoke-RestMethod -Uri 'https://api.github.com/repos/rust-lang/rust/releases/latest' -UserAgent 'PSWinUtil' -ErrorAction Stop
        $release.tag_name
        return
    }
    for ($page = 1; ; $page++) {
        $uri = "https://api.github.com/repos/rust-lang/rust/tags?per_page=100&page=$page"
        $tags = @(Invoke-RestMethod -Uri $uri -UserAgent 'PSWinUtil' -ErrorAction Stop | ForEach-Object { $_ })
        foreach ($tag in $tags) {
            if ($tag.name -match '^[0-9]+\.[0-9]+\.[0-9]+$') {
                $tag.name
            }
        }
        if ($tags.Count -lt 100) { break }
    }
}
