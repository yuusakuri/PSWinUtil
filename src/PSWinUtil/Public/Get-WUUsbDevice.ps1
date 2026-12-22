function Get-WUUsbDevice {
    <#
    .SYNOPSIS
    Lists USB storage disks.

    .DESCRIPTION
    Lists USB storage disks.

    .EXAMPLE
    Get-WUUsbDevice

    Lists USB storage disks.
    #>
    [CmdletBinding()]
    param()

    Get-Disk -ErrorAction Stop | Where-Object BusType -EQ 'USB'
}
