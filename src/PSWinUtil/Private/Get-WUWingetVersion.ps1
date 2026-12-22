function Get-WUWingetVersion {
    [CmdletBinding()]
    [OutputType([string])]
    param(
        [Parameter(Mandatory = $true)]
        [string]$Id,

        [switch]$Latest
    )

    $arguments = @('show', '--id', $Id, '--exact', '--source', 'winget', '--versions', '--accept-source-agreements', '--disable-interactivity')
    $result = Invoke-WUNativeCommand -Command 'winget.exe' -ArgumentList $arguments -CaptureOutput -WhatIf:$false -Confirm:$false -ErrorAction Stop
    $table = $false
    foreach ($line in ($result.StandardOutput | Split-WUNewLine)) {
        if ($line -match '^\s*-{3,}\s*$') {
            $table = $true
            continue
        }
        if ($table -and $line -match '^\s*([0-9]+(?:\.[0-9]+)+(?:-[0-9]+)?(?:\+[\w.-]+)?)\s*$') {
            $Matches[1]
            if ($Latest) { return }
        }
    }
}
