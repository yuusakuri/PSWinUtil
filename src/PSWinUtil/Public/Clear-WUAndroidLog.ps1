function Clear-WUAndroidLog {
    <#
    .SYNOPSIS
    Clears the log buffers on an Android device.
    #>
    [CmdletBinding(SupportsShouldProcess = $true)]
    param(
        [ValidatePattern('^[^\r\n\s]+$')]
        [string]$Serial
    )

    if (-not $PSCmdlet.ShouldProcess($(if ($Serial) { $Serial } else { 'selected Android device' }), 'Clears the log buffers on an Android device')) {
        return
    }

    Invoke-WUAdbCommand -Device -Serial $Serial -ArgumentList @('logcat', '-c')
}
