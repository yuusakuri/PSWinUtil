function Get-WUHostName {
    <#
    .SYNOPSIS
    Gets the Windows computer name.

    .DESCRIPTION
    Gets the Windows computer name.

    .EXAMPLE
    Get-WUHostName

    Gets the Windows computer name.
    #>
    [CmdletBinding()]
    [OutputType([string])]
    param()

    [Environment]::MachineName
}
