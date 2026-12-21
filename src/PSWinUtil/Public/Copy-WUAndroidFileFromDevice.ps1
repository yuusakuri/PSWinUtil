function Copy-WUAndroidFileFromDevice {
    <#
    .SYNOPSIS
    Copies files from an Android device.

    .DESCRIPTION
    Copies files from an Android device.

    .PARAMETER DevicePath
    Specifies the absolute path on the Android device.

    .PARAMETER LiteralPath
    Specifies a file system path without wildcard expansion.

    .PARAMETER Serial
    Specifies the ADB device serial.

    .EXAMPLE
    Copy-WUAndroidFileFromDevice -DevicePath /sdcard/example.txt -LiteralPath '.\example.txt'

    Copies files from an Android device.
    #>
    [CmdletBinding(SupportsShouldProcess = $true)]
    param(
        [Parameter(Mandatory = $true)]
        [ValidatePattern('^[^-]')]
        [string]$DevicePath,

        [Parameter(Mandatory = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$LiteralPath,

        [ValidatePattern('^[^\r\n\s]+$')]
        [string]$Serial
    )

    if (-not $PSCmdlet.ShouldProcess($DevicePath, 'Copies files from an Android device')) {
        return
    }

    $localPath = ConvertTo-WUFullPath -Path $LiteralPath
    Invoke-WUAdbCommand -Device -Serial $Serial -ArgumentList @('pull', $DevicePath, $localPath)
}
