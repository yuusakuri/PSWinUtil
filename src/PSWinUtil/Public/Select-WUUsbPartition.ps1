function Select-WUUsbPartition {
    <#
    .SYNOPSIS
    Selects a partition on a USB disk.

    .DESCRIPTION
    Selects a partition on a USB disk.

    .PARAMETER DriveLetter
    Specifies the USB volume drive letter without a colon.

    .PARAMETER DiskNumber
    Specifies the disk number reported by Get-Disk.

    .PARAMETER PartitionNumber
    Specifies the partition number reported by Get-Partition.

    .EXAMPLE
    Select-WUUsbPartition -DriveLetter E

    Selects a partition on a USB disk.
    #>
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true, ParameterSetName = 'Letter')]
        [ValidatePattern('^[a-zA-Z]$')]
        [string]$DriveLetter,

        [Parameter(Mandatory = $true, ParameterSetName = 'Number')]
        [ValidateRange(0, 2147483647)]
        [int]$DiskNumber,

        [Parameter(Mandatory = $true, ParameterSetName = 'Number')]
        [ValidateRange(1, 2147483647)]
        [int]$PartitionNumber
    )

    $partition = if ($PSCmdlet.ParameterSetName -eq 'Letter') {
        Get-Partition -DriveLetter $DriveLetter -ErrorAction Stop
    } else {
        Get-Partition -DiskNumber $DiskNumber -PartitionNumber $PartitionNumber -ErrorAction Stop
    }
    [void](Get-WUUsbDisk -DiskNumber $partition.DiskNumber)
    $partition
}
