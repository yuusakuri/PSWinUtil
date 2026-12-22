function Get-WUArchiveTestResult {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$LiteralPath
    )

    $command = Get-WUSevenZipCommand
    $result = Invoke-WUNativeCommand -Command $command -ArgumentList @('t', '-y', '-p', '--', $LiteralPath) -CaptureOutput -ContinueExitCodes 1, 2 -WhatIf:$false -Confirm:$false -ErrorAction Stop
    $diagnostic = $result.StandardOutput + [Environment]::NewLine + $result.StandardError
    $corrupt = $result.ExitCode -eq 2 -and
    $diagnostic -match '(?im)^[ \t]*(?:ERROR:[ \t]*)?(?:CRC Failed|Headers Error|Unexpected end of (?:archive|data))(?:[ \t]*:.*|[ \t]*)\r?$' -and
    $diagnostic -notmatch '(?i)encrypted|password|access is denied|permission denied'
    [pscustomobject]@{
        Valid = $result.ExitCode -eq 0
        Corrupt = $corrupt
        Diagnostic = $diagnostic.Trim()
    }
}
