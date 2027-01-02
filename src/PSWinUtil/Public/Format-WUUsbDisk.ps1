function Format-WUUsbDisk {
    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [OutputType('Microsoft.Management.Infrastructure.CimInstance#ROOT/Microsoft/Windows/Storage/MSFT_Volume')]
    param(
        [Parameter(Position = 0)]
        [ValidateRange(0, [int]::MaxValue)]
        [int]$DiskNumber,

        [ValidateSet('FAT32', 'exFAT', 'NTFS')]
        [string]$FileSystem = 'FAT32',

        [ValidateSet('MBR', 'GPT')]
        [string]$PartitionStyle = 'MBR',

        [ValidatePattern('^[A-Za-z]$')]
        [string]$DriveLetter,

        [ValidateLength(1, 32)]
        [string]$FileSystemLabel,

        [switch]$PassThru
    )

    $diskParameters = @{}
    if ($PSBoundParameters.ContainsKey('DiskNumber')) {
        $diskParameters.DiskNumber = $DiskNumber
    }

    $disk = Get-WUUsbDisk @diskParameters
    $targetDiskNumber = $disk.Number
    $target = "Disk $targetDiskNumber ($($disk.FriendlyName))"
    if (-not $PSCmdlet.ShouldProcess($target, "Erase all data and format as $FileSystem")) {
        return
    }

    $volumeParameters = @{
        DiskNumber = $targetDiskNumber
        FileSystem = $FileSystem
        PartitionStyle = $PartitionStyle
    }
    if ($PSBoundParameters.ContainsKey('DriveLetter')) {
        $volumeParameters.DriveLetter = $DriveLetter
    }

    if ($PSBoundParameters.ContainsKey('FileSystemLabel')) {
        $volumeParameters.FileSystemLabel = $FileSystemLabel
    }

    $assignedDriveLetter = Initialize-WUUsbDiskVolume @volumeParameters
    if ($PassThru) {
        Get-Volume -DriveLetter ([char]$assignedDriveLetter) -ErrorAction Stop
    }
}
