function Find-WUChromeProfile {
    [CmdletBinding()]
    [OutputType([IO.DirectoryInfo])]
    param(
        [Parameter(Mandatory = $true)]
        [ValidatePattern('^[^\s@]+@[^\s@]+$')]
        [string]$Email,

        [ValidateNotNullOrEmpty()]
        [string]$UserDataPath = (Join-Path -Path $env:LOCALAPPDATA -ChildPath 'Google\Chrome\User Data')
    )

    foreach ($chromeProfile in (Get-ChildItem -LiteralPath $UserDataPath -Directory -ErrorAction Stop)) {
        $preferenceFile = Join-Path -Path $chromeProfile.FullName -ChildPath 'Preferences'
        if ($chromeProfile.Name -notmatch '^(Default|Profile \d+)$' -or -not (Test-Path -LiteralPath $preferenceFile -PathType Leaf)) {
            continue
        }
        if ((Get-WUChromeProfileEmail -ProfilePath $chromeProfile.FullName) -ieq $Email) {
            $chromeProfile
        }
    }
}
