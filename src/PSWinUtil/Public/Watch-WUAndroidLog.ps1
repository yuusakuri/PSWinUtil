function Watch-WUAndroidLog {
    [CmdletBinding()]
    param(
        [ValidatePattern('^[^\r\n\s]+$')]
        [string]$Serial
    )

    Invoke-WUAdbCommand -Device -Serial $Serial -ArgumentList @('logcat')
}
