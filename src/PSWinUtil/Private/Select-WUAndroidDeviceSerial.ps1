function Select-WUAndroidDeviceSerial {
    [CmdletBinding()]
    [OutputType([string])]
    param([string]$Serial)

    if ($Serial) {
        return $Serial
    }
    if ($env:ANDROID_SERIAL) {
        return $env:ANDROID_SERIAL
    }
    $devices = @(Get-WUConnectedAndroidDevice | Where-Object State -EQ 'device')
    if ($devices.Count -eq 0) {
        throw 'No Android device is ready. Connect and authorize an Android device.'
    }
    if ($devices.Count -eq 1) {
        return $devices[0].Serial
    }
    $options = for ($index = 0; $index -lt $devices.Count; $index++) {
        "$($index + 1)=$($devices[$index].Serial)"
    }
    $answer = Read-Host -Prompt ('Select an Android device (' + ($options -join ', ') + ')')
    $selected = 0
    if (-not [int]::TryParse($answer, [ref]$selected) -or $selected -lt 1 -or $selected -gt $devices.Count) {
        throw 'Specify a listed device or use the Serial parameter.'
    }
    $devices[$selected - 1].Serial
}
