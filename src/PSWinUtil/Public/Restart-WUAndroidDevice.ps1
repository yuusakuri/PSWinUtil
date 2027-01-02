function Restart-WUAndroidDevice {
    [CmdletBinding(SupportsShouldProcess = $true)]
    param(
        [ValidatePattern('^[^\r\n\s]+$')]
        [string]$Serial
    )

    if (-not $PSCmdlet.ShouldProcess($(if ($Serial) { $Serial } else { 'selected Android device' }), 'Restarts an Android device')) {
        return
    }

    Invoke-WUAdbCommand -Device -Serial $Serial -ArgumentList @('reboot')
}
