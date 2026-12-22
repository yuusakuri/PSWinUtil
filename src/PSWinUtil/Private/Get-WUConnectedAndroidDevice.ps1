function Get-WUConnectedAndroidDevice {
    [CmdletBinding()]
    [OutputType([pscustomobject])]
    param()

    $result = Invoke-WUNativeCommand -Command 'adb.exe' -ArgumentList @('devices', '-l') -CaptureOutput -WhatIf:$false -Confirm:$false -ErrorAction Stop
    foreach ($line in ($result.StandardOutput | Split-WUNewLine | Select-Object -Skip 1)) {
        if ($line -match '^([^\s]+)\s+(device|offline|unauthorized|recovery|sideload|bootloader|rescue|no permissions)(?:\s+(.*))?$') {
            [pscustomobject]@{
                Serial = $Matches[1]
                State = $Matches[2]
                Details = $Matches[3]
            }
        }
    }
}
