function Wait-WUAndroidDevicePath {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$DevicePath,

        [ValidatePattern('^[^\r\n\s]+$')]
        [string]$Serial,

        [ValidateRange(1, 86400)]
        [int]$TimeoutSeconds = 60
    )

    $parameters = Select-WUBoundParameter -BoundParameters $PSBoundParameters -Name 'Serial'
    $device = Wait-WUAndroidDevice -TimeoutSeconds $TimeoutSeconds @parameters
    $quote = [string][char]39
    $escapedPath = $DevicePath.Replace($quote, ($quote + '\' + $quote + $quote))
    $testCommand = 'test -e ' + $quote + $escapedPath + $quote
    $timer = [Diagnostics.Stopwatch]::StartNew()
    do {
        $result = Invoke-WUAdbCommand -Device -Serial $device.Serial -ArgumentList @('shell', $testCommand) -CaptureOutput -ContinueExitCodes 1
        if ($result.ExitCode -eq 0) {
            return
        }
        Start-Sleep -Milliseconds 300
    } while ($timer.Elapsed.TotalSeconds -lt $TimeoutSeconds)

    throw "The specified device path did not appear within $TimeoutSeconds seconds: $DevicePath"
}
