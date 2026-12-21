function Set-WUAndroidDefaultDevice {
    <#
    .SYNOPSIS
    Sets the Android device used by ADB in the current process.

    .DESCRIPTION
    Sets the Android device used by ADB in the current process.

    .PARAMETER Serial
    Specifies the ADB device serial.

    .EXAMPLE
    Set-WUAndroidDefaultDevice -Serial emulator-5554

    Sets the Android device used by ADB in the current process.
    #>
    [CmdletBinding(SupportsShouldProcess = $true)]
    param(
        [Parameter(Mandatory = $true)]
        [ValidatePattern('^[^\r\n\s]+$')]
        [string]$Serial
    )

    if (-not $PSCmdlet.ShouldProcess($Serial, 'Sets the Android device used by ADB in the current process')) {
        return
    }

    $device = Get-WUConnectedAndroidDevice | Where-Object Serial -CEQ $Serial | Select-Object -First 1
    if (-not $device -or $device.State -ne 'device') {
        throw "Android device is not ready: $Serial"
    }
    $env:ANDROID_SERIAL = $device.Serial
}
