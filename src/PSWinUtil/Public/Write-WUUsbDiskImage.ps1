function Write-WUUsbDiskImage {
    <#
    .SYNOPSIS
    Writes a raw disk image to a specifically identified USB disk.

    .DESCRIPTION
    Writes a raw disk image to a specifically identified USB disk.

    .PARAMETER LiteralPath
    Specifies a file system path without wildcard expansion.

    .PARAMETER DiskNumber
    Specifies the USB disk number reported by Get-Disk.

    .PARAMETER SerialNumber
    Confirms the disk serial number reported by Get-Disk.

    .EXAMPLE
    Write-WUUsbDiskImage -LiteralPath '.\system.img' -DiskNumber 3 -SerialNumber '123456' -WhatIf

    Writes a raw disk image to a specifically identified USB disk.
    #>
    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    param(
        [Parameter(Mandatory = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$LiteralPath,

        [Parameter(Mandatory = $true)]
        [ValidateRange(0, 2147483647)]
        [int]$DiskNumber,

        [Parameter(Mandatory = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$SerialNumber
    )

    if (-not $PSCmdlet.ShouldProcess("USB disk $DiskNumber ($SerialNumber)", "Overwrite the selected USB disk with $LiteralPath")) {
        return
    }

    $disk = Get-WUUsbDisk -DiskNumber $DiskNumber
    $serial = ([string]$disk.SerialNumber).Trim()
    if (-not $serial -or $serial -cne $SerialNumber.Trim()) {
        throw 'The disk serial number does not match the requested USB device.'
    }
    if ($disk.IsReadOnly -or $disk.IsOffline) {
        throw 'The selected USB disk must be online and writable.'
    }
    $image = Get-Item -LiteralPath $LiteralPath -ErrorAction Stop
    if ($image -isnot [IO.FileInfo] -or $image.Extension -notin '.img', '.raw', '.bin', '.iso' -or $image.Length -le 0) {
        throw 'Specify a nonempty raw disk image.'
    }
    if ($disk.LogicalSectorSize -le 0 -or $image.Length -gt $disk.Size -or ($image.Length % $disk.LogicalSectorSize) -ne 0) {
        throw 'The image must fit the disk and contain complete logical sectors.'
    }
    $partitions = if ($disk.NumberOfPartitions -gt 0) { @(Get-Partition -DiskNumber $DiskNumber -ErrorAction Stop) }
    $volumes = [System.Collections.Generic.List[string]]::new()
    foreach ($partition in $partitions) {
        if ($partition.IsSystem -or $partition.IsBoot) {
            throw 'The USB disk contains a Windows system or boot partition.'
        }
        $volumePath = $partition.AccessPaths | Where-Object { $_ -match '^\\\\\?\\Volume\{[0-9a-fA-F-]{36}\}\\$' } | Select-Object -First 1
        if ($volumePath) {
            $volumes.Add($volumePath.TrimEnd([char]92))
        } elseif ($partition.DriveLetter -match '^[A-Za-z]$') {
            $volumes.Add("\\.\$($partition.DriveLetter):")
        } elseif ($partition.AccessPaths.Count -gt 0) {
            throw "A mounted volume on USB partition $($partition.PartitionNumber) could not be locked."
        }
    }
    $current = Get-WUUsbDisk -DiskNumber $DiskNumber
    if (([string]$current.SerialNumber).Trim() -cne $serial -or $current.Size -ne $disk.Size -or $current.UniqueId -ne $disk.UniqueId) {
        throw 'The selected USB disk changed during validation.'
    }
    [PSWinUtil.UsbDiskImage]::Write($image.FullName, $DiskNumber, $disk.Size, $disk.LogicalSectorSize, $volumes.ToArray())
    Update-HostStorageCache -ErrorAction Stop
}
