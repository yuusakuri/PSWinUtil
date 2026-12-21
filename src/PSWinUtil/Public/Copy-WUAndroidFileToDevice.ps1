function Copy-WUAndroidFileToDevice {
    <#
    .SYNOPSIS
    Copies files to an Android device.

    .DESCRIPTION
    Copies files to an Android device.

    .PARAMETER DevicePath
    Specifies the absolute path on the Android device.

    .PARAMETER LiteralPath
    Specifies a file system path without wildcard expansion.

    .PARAMETER Serial
    Specifies the ADB device serial.

    .EXAMPLE
    Copy-WUAndroidFileToDevice -DevicePath /sdcard/example.txt -LiteralPath '.\example.txt'

    Copies files to an Android device.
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

    if (-not $PSCmdlet.ShouldProcess($DevicePath, 'Copies files to an Android device')) {
        return
    }

    $localPath = ConvertTo-WUFullPath -Path $LiteralPath
    [void](Get-Item -LiteralPath $localPath -ErrorAction Stop)
    Invoke-WUAdbCommand -Device -Serial $Serial -ArgumentList @('push', $localPath, $DevicePath)
}
