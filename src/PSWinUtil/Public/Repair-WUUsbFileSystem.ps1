function Repair-WUUsbFileSystem {
    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    param(
        [Parameter(Mandatory = $true)]
        [ValidatePattern('^[a-zA-Z]$')]
        [string]$DriveLetter,

        [switch]$ScanOnly
    )

    if (-not $PSCmdlet.ShouldProcess($DriveLetter, 'Scans or repairs the file system on a USB volume')) {
        return
    }

    $partition = Select-WUUsbPartition -DriveLetter $DriveLetter
    if ($ScanOnly) {
        $volume = Get-Volume -DriveLetter $partition.DriveLetter -ErrorAction Stop
        if ($volume.FileSystem -in @('FAT', 'FAT32', 'exFAT')) {
            Invoke-WUNativeCommand -Command 'chkdsk.exe' -ArgumentList @("$($partition.DriveLetter):") -CaptureOutput -Confirm:$false -ErrorAction Stop
            return
        }
        Repair-Volume -DriveLetter $partition.DriveLetter -Scan -ErrorAction Stop
        return
    }
    Repair-Volume -DriveLetter $partition.DriveLetter -OfflineScanAndFix -Confirm:$false -ErrorAction Stop
}
