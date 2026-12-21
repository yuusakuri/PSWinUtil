function Watch-WUAndroidLog {
    <#
    .SYNOPSIS
    Follows the logs on an Android device.

    .DESCRIPTION
    Follows the logs on an Android device.

    .PARAMETER Serial
    Specifies the ADB device serial.

    .EXAMPLE
    Watch-WUAndroidLog

    Follows the logs on an Android device.
    #>
    [CmdletBinding()]
    param(
        [ValidatePattern('^[^\r\n\s]+$')]
        [string]$Serial
    )

    Invoke-WUAdbCommand -Device -Serial $Serial -ArgumentList @('logcat')
}
