function Install-WUUserFontPackage {
    [Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSUseShouldProcessForStateChangingFunctions', '', Justification = 'The calling public font command confirms before installing.')]
    [CmdletBinding()]
    param(
        [uri]$Uri,

        [string]$Sha256,

        [string[]]$FontFile,

        [hashtable]$DisplayName = @{},

        [switch]$Archive
    )

    $tempDirectory = Join-Path -Path ([IO.Path]::GetTempPath()) -ChildPath ([guid]::NewGuid().ToString('N'))
    [void][IO.Directory]::CreateDirectory($tempDirectory)
    $registryPath = 'Registry::HKEY_CURRENT_USER\Software\Microsoft\Windows NT\CurrentVersion\Fonts'
    $fontChanged = $false
    $fontDirectory = Join-Path -Path $env:LOCALAPPDATA -ChildPath 'Microsoft\Windows\Fonts'
    try {
        $source = Join-Path -Path $tempDirectory -ChildPath 'font-package'
        Invoke-WUHttpFileDownload -Uri $Uri -Path $source -Confirm:$false -ErrorAction Stop | Out-Null
        if ((Get-FileHash -LiteralPath $source -Algorithm SHA256 -ErrorAction Stop).Hash -ine $Sha256) {
            throw 'The downloaded font package failed SHA-256 verification.'
        }

        if ($Archive) {
            Expand-WUUserFontPackage -ArchivePath $source -LiteralPath $tempDirectory -FontFile $FontFile
        } else {
            Move-Item -LiteralPath $source -Destination (Join-Path -Path $tempDirectory -ChildPath $FontFile[0]) -Confirm:$false -ErrorAction Stop
        }

        [void][IO.Directory]::CreateDirectory($fontDirectory)
        foreach ($name in $FontFile) {
            $destination = Join-Path -Path $fontDirectory -ChildPath $name
            $staged = Join-Path -Path $tempDirectory -ChildPath $name
            $existing = if ([IO.File]::Exists($destination)) {
                (Get-FileHash -LiteralPath $destination -Algorithm SHA256 -ErrorAction Stop).Hash
            }
            $changed = $existing -ne (Get-FileHash -LiteralPath $staged -Algorithm SHA256 -ErrorAction Stop).Hash
            $type = if ($name.EndsWith('.otf')) { 'OpenType' } else { 'TrueType' }
            $fontName = if ($DisplayName.ContainsKey($name)) { $DisplayName[$name] } else { [IO.Path]::GetFileNameWithoutExtension($name) -replace '-', ' ' }
            $registryName = "$fontName ($type)"
            $registered = Get-WURegistryProperty -Path $registryPath -Name $registryName -ErrorAction Stop
            if (-not $changed -and $registered.Value -eq $destination) {
                continue
            }
            if ($changed) {
                Update-WUUserFontFile -Source $staged -Destination $destination -Replace:($null -ne $existing)
            }
            if (-not (Invoke-WUUserFontResource -Action Load -Path $destination)) {
                throw "Windows could not load the font $destination."
            }
            try {
                Set-WURegistryProperty -Path $registryPath -Name $registryName -Value $destination -Type String -Confirm:$false -ErrorAction Stop
                $fontChanged = $true
            } catch {
                [void](Invoke-WUUserFontResource -Action Unload -Path $destination)
                throw
            }
        }
    } finally {
        if ($fontChanged) {
            [void](Invoke-WUUserFontResource -Action Broadcast)
        }
        Remove-Item -LiteralPath $tempDirectory -Recurse -Force -Confirm:$false -ErrorAction SilentlyContinue
    }
}
