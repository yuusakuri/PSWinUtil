function Invoke-WUAdbCommand {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string[]]$ArgumentList,

        [string]$Serial,

        [switch]$Device,

        [switch]$CaptureOutput,

        [int[]]$ContinueExitCodes = @()
    )

    if ($Device) {
        $target = Select-WUAndroidDeviceSerial -Serial $Serial
        $ArgumentList = @('-s', $target) + $ArgumentList
    }
    $result = Invoke-WUNativeCommand -Command 'adb.exe' -ArgumentList $ArgumentList -CaptureOutput:$CaptureOutput -ContinueExitCodes $ContinueExitCodes -WhatIf:$false -Confirm:$false -ErrorAction Stop
    if ($CaptureOutput) {
        $result
    }
}
