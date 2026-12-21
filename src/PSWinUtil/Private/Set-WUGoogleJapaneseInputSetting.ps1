function Set-WUGoogleJapaneseInputSetting {
    [Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSUseShouldProcessForStateChangingFunctions', '', Justification = 'The public commands confirm before updating the Google Japanese Input configuration.')]
    [CmdletBinding()]
    param(
        [string]$LiteralPath,

        [int]$Field,

        [int]$Value,

        [switch]$StopConverter
    )

    $configuration = Get-Item -LiteralPath $LiteralPath -Force -ErrorAction Stop
    if ($configuration -isnot [IO.FileInfo] -or $configuration.Name -ne 'config1.db' -or
        $configuration.Length -gt 16MB -or ($configuration.Attributes -band [IO.FileAttributes]::ReparsePoint)) {
        throw 'Specify an existing Google Japanese Input config1.db file.'
    }

    $sessionId = [Diagnostics.Process]::GetCurrentProcess().SessionId
    $settingsTool = Get-Process -Name 'GoogleIMEJaTool' -ErrorAction SilentlyContinue | Where-Object SessionId -EQ $sessionId
    if ($settingsTool) {
        throw 'Close the Google Japanese Input Properties dialog before changing the configuration.'
    }
    $converter = @(Get-Process -Name 'GoogleIMEJaConverter' -ErrorAction SilentlyContinue | Where-Object SessionId -EQ $sessionId)
    if ($converter.Count -gt 0) {
        if (-not $StopConverter) {
            throw 'Close the Google Japanese Input converter or specify StopConverter explicitly.'
        }
        $converter | Stop-Process -Confirm:$false -ErrorAction Stop
        foreach ($process in $converter) {
            if (-not $process.WaitForExit(3000)) {
                throw 'The Google Japanese Input converter did not exit.'
            }
        }
    }

    $original = [IO.File]::ReadAllBytes($configuration.FullName)
    $updated = [PSWinUtil.GoogleJapaneseInputConfig]::SetEnum($original, $Field, $Value)
    if ([Collections.StructuralComparisons]::StructuralEqualityComparer.Equals($original, $updated)) {
        return
    }
    $temporary = Join-Path -Path $configuration.DirectoryName -ChildPath ([guid]::NewGuid().ToString('N') + '.tmp')
    $backup = $configuration.FullName + '.' + [DateTime]::UtcNow.ToString('yyyyMMddHHmmssfffffff') + '.bak'
    try {
        [IO.File]::WriteAllBytes($temporary, $updated)
        $latest = [IO.File]::ReadAllBytes($configuration.FullName)
        if (-not [Collections.StructuralComparisons]::StructuralEqualityComparer.Equals($original, $latest)) {
            throw 'Google Japanese Input modified the file during the update. Retry after closing it.'
        }
        [IO.File]::Replace($temporary, $configuration.FullName, $backup)
    } finally {
        if ([IO.File]::Exists($temporary)) { [IO.File]::Delete($temporary) }
    }
}
