function Export-WUChromeUserData {
    [CmdletBinding(SupportsShouldProcess = $true)]
    [OutputType([IO.FileInfo])]
    param(
        [Parameter(Mandatory = $true)]
        [ValidatePattern('^[^\s@]+@[^\s@]+$')]
        [string]$Email,

        [ValidateNotNullOrEmpty()]
        [string]$UserDataPath = (Join-Path -Path $env:LOCALAPPDATA -ChildPath 'Google\Chrome\User Data'),

        [ValidateNotNullOrEmpty()]
        [string]$Destination
    )

    if (-not $PSCmdlet.ShouldProcess($Email, 'Exports bookmarks and preferences for matching Chrome profiles')) {
        return
    }

    $profiles = @(Find-WUChromeProfile -Email $Email -UserDataPath $UserDataPath)
    if ($profiles.Count -eq 0) {
        throw 'No Chrome profile has the specified email address.'
    }
    $outputDirectory = if ($Destination) { ConvertTo-WUFullPath -Path $Destination } else {
        Join-Path -Path ([IO.Path]::GetTempPath()) -ChildPath ('PSWinUtil-Chrome-' + [guid]::NewGuid().ToString('N'))
    }
    [void][IO.Directory]::CreateDirectory($outputDirectory)
    foreach ($chromeProfile in $profiles) {
        $preferences = Join-Path -Path $outputDirectory -ChildPath "$($chromeProfile.Name)_preferences.json"
        Export-WUChromePreference -ProfilePath $chromeProfile.FullName -Destination $preferences -WhatIf:$false -Confirm:$false
        if (Test-Path -LiteralPath (Join-Path $chromeProfile.FullName 'Bookmarks') -PathType Leaf) {
            $bookmarks = Join-Path -Path $outputDirectory -ChildPath "$($chromeProfile.Name)_bookmarks.json"
            Export-WUChromeBookmark -ProfilePath $chromeProfile.FullName -Destination $bookmarks -WhatIf:$false -Confirm:$false
        }
    }
}
