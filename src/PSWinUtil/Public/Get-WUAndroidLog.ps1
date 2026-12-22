function Get-WUAndroidLog {
    <#
    .SYNOPSIS
    Reads the log buffers on an Android device.

    .DESCRIPTION
    Reads the log buffers on an Android device.

    .PARAMETER Serial
    Specifies the ADB device serial.

    .EXAMPLE
    Get-WUAndroidLog

    Reads the log buffers on an Android device.
    #>
    [CmdletBinding()]
    [OutputType([string])]
    param(
        [ValidatePattern('^[^\r\n\s]+$')]
        [string]$Serial
    )

    (Invoke-WUAdbCommand -Device -Serial $Serial -ArgumentList @('logcat', '-d') -CaptureOutput).StandardOutput | Split-WUNewLine
}
