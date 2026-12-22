function Wait-WUAndroidDevice {
    <#
    .SYNOPSIS
    Waits until an Android device is ready for ADB commands.

    .DESCRIPTION
    Waits until an Android device is ready for ADB commands.

    .PARAMETER Serial
    Specifies the ADB device serial.

    .PARAMETER TimeoutSeconds
    Specifies the maximum wait in seconds.

    .EXAMPLE
    Wait-WUAndroidDevice

    Waits until an Android device is ready for ADB commands.
    #>
    [CmdletBinding()]
    [OutputType([pscustomobject])]
    param(
        [ValidatePattern('^[^\r\n\s]+$')]
        [string]$Serial,

        [ValidateRange(1, 86400)]
        [int]$TimeoutSeconds = 60
    )

    $target = if ($Serial) { $Serial } else { $env:ANDROID_SERIAL }
    $timer = [Diagnostics.Stopwatch]::StartNew()
    do {
        $device = Get-WUConnectedAndroidDevice | Where-Object {
            $_.State -eq 'device' -and (-not $target -or $_.Serial -ceq $target)
        } | Select-Object -First 1
        if ($device) {
            return $device
        }
        Start-Sleep -Milliseconds 300
    } while ($timer.Elapsed.TotalSeconds -lt $TimeoutSeconds)

    throw "An Android device did not become ready within $TimeoutSeconds seconds."
}
