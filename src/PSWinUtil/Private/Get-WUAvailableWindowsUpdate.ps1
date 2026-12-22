function Get-WUAvailableWindowsUpdate {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [ValidateSet('QualityUpdate', 'FeatureUpdate')]
        [string]$UpdateType
    )

    $session = New-Object -ComObject Microsoft.Update.Session -ErrorAction Stop
    $searcher = $session.CreateUpdateSearcher()
    $result = $searcher.Search("IsInstalled=0 and IsHidden=0 and Type='Software'")
    if ($result.ResultCode -ne 2) {
        throw "Windows Update search failed with result code $($result.ResultCode)."
    }
    foreach ($update in $result.Updates) {
        $categoryIds = @($update.Categories | ForEach-Object CategoryID)
        $isUpgrade = '3689bdc8-b205-4af4-8d4a-a63924c5e9d5' -in $categoryIds
        if (($UpdateType -eq 'FeatureUpdate' -and $isUpgrade -and $update.Title -match '\bWindows 11\b') -or
            ($UpdateType -eq 'QualityUpdate' -and -not $isUpgrade)) {
            $update
        }
    }
}
