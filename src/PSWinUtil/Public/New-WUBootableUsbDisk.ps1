function New-WUBootableUsbDisk {
    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [OutputType('Microsoft.Management.Infrastructure.CimInstance#ROOT/Microsoft/Windows/Storage/MSFT_Volume')]
    param(
        [Parameter(Mandatory = $true, Position = 0)]
        [ValidateNotNullOrEmpty()]
        [string]$ImagePath,

        [Parameter(Position = 1)]
        [ValidateRange(0, [int]::MaxValue)]
        [int]$DiskNumber,

        [switch]$PassThru
    )

    $fat32MaximumPartitionSize = 32000MB
    $fat32MaximumLabelLength = 11

    $image = Get-Item -LiteralPath $ImagePath -ErrorAction Stop
    if ($image.PSIsContainer -or $image.Extension -ne '.iso') {
        throw [System.ArgumentException]::new("The path is not an ISO image file: $ImagePath", 'ImagePath')
    }

    $imageFullPath = $image.FullName
    $diskParameters = @{}
    if ($PSBoundParameters.ContainsKey('DiskNumber')) {
        $diskParameters.DiskNumber = $DiskNumber
    }

    $disk = Get-WUUsbDisk @diskParameters
    $targetDiskNumber = $disk.Number
    $target = "Disk $targetDiskNumber ($($disk.FriendlyName))"
    if (-not $PSCmdlet.ShouldProcess($target, "Erase all data and write $imageFullPath")) {
        return
    }

    Write-Verbose -Message "Mounting $imageFullPath."
    Mount-DiskImage -ImagePath $imageFullPath -StorageType ISO -Access ReadOnly -ErrorAction Stop | Out-Null
    try {
        $isoVolume = Get-WUIsoVolume -ImagePath $imageFullPath
        $capacity = [math]::Min([long]$disk.Size, [long]$fat32MaximumPartitionSize)
        Assert-WUIsoContent -SourceRoot $isoVolume.Root -Capacity $capacity

        $volumeParameters = @{
            DiskNumber = $targetDiskNumber
            FileSystem = 'FAT32'
            PartitionStyle = 'MBR'
        }
        $label = ($isoVolume.FileSystemLabel.ToUpperInvariant() -replace '[^A-Z0-9_ -]', '_')
        if ($label.Length -gt $fat32MaximumLabelLength) {
            $label = $label.Substring(0, $fat32MaximumLabelLength)
        }

        $label = $label.Trim()
        if ($label.Length -gt 0) {
            $volumeParameters.FileSystemLabel = $label
        }

        $assignedDriveLetter = Initialize-WUUsbDiskVolume @volumeParameters
        Copy-WUIsoContent -SourceRoot $isoVolume.Root -DestinationRoot "${assignedDriveLetter}:\"
    } finally {
        Dismount-DiskImage -ImagePath $imageFullPath -ErrorAction Stop | Out-Null
    }

    if ($PassThru) {
        Get-Volume -DriveLetter ([char]$assignedDriveLetter) -ErrorAction Stop
    }
}
