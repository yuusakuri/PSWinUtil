function Set-WUHostName {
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
