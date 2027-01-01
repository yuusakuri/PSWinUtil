function Test-WUCommand {
    [CmdletBinding()]
    [OutputType([bool])]
    param(
        [Parameter(Mandatory = $true, Position = 0)]
        [ValidateNotNullOrEmpty()]
        [string[]]$Name
    )

    foreach ($commandName in $Name) {
        $null -ne (Get-Command -Name $commandName -ErrorAction Ignore)
    }
}
