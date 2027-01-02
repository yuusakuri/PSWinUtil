function Select-WUUsbPartition {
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
