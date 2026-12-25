function Get-WUAndroidDeviceScreenshot {
    <#
    .SYNOPSIS
    Saves a PNG screenshot from an Android device.

    .DESCRIPTION
    Saves a PNG screenshot from an Android device.

    .PARAMETER LiteralPath
    Specifies a file system path without wildcard expansion.

    .PARAMETER Serial
    Specifies the ADB device serial.

    .PARAMETER Force
    Allows the explicitly selected operation to overwrite or force removal.

    .EXAMPLE
    Get-WUAndroidDeviceScreenshot -LiteralPath '.\example.txt'

    Saves a PNG screenshot from an Android device.
    #>
    [CmdletBinding(SupportsShouldProcess = $true)]
    [OutputType([IO.FileInfo])]
    param(
        [Parameter(Mandatory = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$LiteralPath,

        [ValidatePattern('^[^\r\n\s]+$')]
        [string]$Serial,

        [switch]$Force
    )

    if (-not $PSCmdlet.ShouldProcess($LiteralPath, 'Saves a PNG screenshot from an Android device')) {
        return
    }

    $target = Select-WUAndroidDeviceSerial -Serial $Serial
    $destination = ConvertTo-WUFullPath -Path $LiteralPath
    if (-not $Force -and (Test-Path -LiteralPath $destination)) {
        throw "A file already exists: $destination"
    }
    $application = Get-Command -Name 'adb.exe' -CommandType Application -ErrorAction Stop | Select-Object -First 1
    $temporaryPath = Join-Path -Path ([IO.Path]::GetDirectoryName($destination)) -ChildPath ([guid]::NewGuid().ToString('N') + '.tmp')
    $process = [Diagnostics.Process]::new()
    try {
        $process.StartInfo.FileName = $application.Path
        $process.StartInfo.Arguments = (@('-s', $target, 'exec-out', 'screencap', '-p') | ForEach-Object {
                ConvertTo-WUCommandLineArgument -Argument $_
            }) -join ' '
        $process.StartInfo.UseShellExecute = $false
        $process.StartInfo.RedirectStandardOutput = $true
        [void]$process.Start()
        $stream = [IO.File]::Open($temporaryPath, [IO.FileMode]::CreateNew)
        try {
            $process.StandardOutput.BaseStream.CopyTo($stream)
        } finally {
            $stream.Dispose()
        }
        $process.WaitForExit()
        if ($process.ExitCode -ne 0 -or (Get-Item -LiteralPath $temporaryPath).Length -lt 8) {
            throw 'ADB did not return a screenshot.'
        }
        Move-Item -LiteralPath $temporaryPath -Destination $destination -Force:$Force -Confirm:$false -ErrorAction Stop
        Get-Item -LiteralPath $destination
    } finally {
        $process.Dispose()
        if (Test-Path -LiteralPath $temporaryPath) {
            Remove-Item -LiteralPath $temporaryPath -Confirm:$false -ErrorAction SilentlyContinue
        }
    }
}
