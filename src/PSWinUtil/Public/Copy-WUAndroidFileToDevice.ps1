function Copy-WUAndroidFileToDevice {
    <#
    .SYNOPSIS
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
