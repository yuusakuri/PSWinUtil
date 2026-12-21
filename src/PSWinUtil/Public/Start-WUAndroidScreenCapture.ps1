function Start-WUAndroidScreenCapture {
    <#
    .SYNOPSIS
    Saves Android screenshots at regular intervals.

    .DESCRIPTION
    Saves Android screenshots at regular intervals.

    .PARAMETER LiteralPath
    Specifies a file system path without wildcard expansion.

    .PARAMETER Serial
    Specifies the ADB device serial.

    .PARAMETER IntervalSeconds
    Specifies the interval in seconds between captures.

    .PARAMETER Count
    Specifies how many captures to save. Zero continues until interrupted.

    .EXAMPLE
    Start-WUAndroidScreenCapture -LiteralPath '.\example.txt'

    Saves Android screenshots at regular intervals.
    #>
    [CmdletBinding(SupportsShouldProcess = $true)]
    [OutputType([IO.FileInfo])]
    param(
        [Parameter(Mandatory = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$LiteralPath,

        [ValidatePattern('^[^\r\n\s]+$')]
        [string]$Serial,

        [ValidateRange(1, 86400)]
        [int]$IntervalSeconds = 5,

        [ValidateRange(0, 2147483647)]
        [int]$Count = 0
    )

    if (-not $PSCmdlet.ShouldProcess($LiteralPath, 'Saves Android screenshots at regular intervals')) {
        return
    }

    $directory = ConvertTo-WUFullPath -Path $LiteralPath
    [void][IO.Directory]::CreateDirectory($directory)
    $target = Select-WUAndroidDeviceSerial -Serial $Serial
    for ($index = 0; $Count -eq 0 -or $index -lt $Count; $index++) {
        $name = 'screen-' + [DateTime]::UtcNow.ToString('yyyyMMddTHHmmss.fffffffZ') + '.png'
        Get-WUAndroidDeviceScreenshot -Serial $target -LiteralPath (Join-Path -Path $directory -ChildPath $name) -WhatIf:$false -Confirm:$false
        if ($Count -eq 0 -or $index + 1 -lt $Count) {
            Start-Sleep -Seconds $IntervalSeconds
        }
    }
}
