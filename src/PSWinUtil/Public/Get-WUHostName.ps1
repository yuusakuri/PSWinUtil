function Get-WUHostName {
    [CmdletBinding()]
    [OutputType([string])]
    param()

    [Environment]::MachineName
}
