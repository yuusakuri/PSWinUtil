function Get-WUUsbDevice {
    [CmdletBinding()]
    param()

    Get-Disk -ErrorAction Stop | Where-Object BusType -EQ 'USB'
}
