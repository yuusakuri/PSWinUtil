function Restart-WUAndroidDevice {
    <#
    .SYNOPSIS
    Restarts an Android device.

    .DESCRIPTION
    Restarts an Android device.

    .PARAMETER Serial
    Specifies the ADB device serial.

    .EXAMPLE
    Restart-WUAndroidDevice

    Restarts an Android device.
    #>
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
