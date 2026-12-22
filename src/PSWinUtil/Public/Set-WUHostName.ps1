function Set-WUHostName {
    <#
    .SYNOPSIS
    Renames the local Windows computer.

    .DESCRIPTION
    Renames the local Windows computer.

    .PARAMETER Name
    Specifies the item name.

    .EXAMPLE
    Set-WUHostName -Name example

    Renames the local Windows computer.
    #>
    [CmdletBinding(SupportsShouldProcess = $true)]
    param(
        [Parameter(Mandatory = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$Name
    )

    if (-not $PSCmdlet.ShouldProcess($Name, 'Renames the local Windows computer')) {
        return
    }

    Rename-Computer -NewName $Name -Confirm:$false -ErrorAction Stop
}
