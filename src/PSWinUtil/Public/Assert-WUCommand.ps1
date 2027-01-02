function Assert-WUCommand {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true, Position = 0)]
        [ValidateNotNullOrEmpty()]
        [string[]]$Name
    )

    foreach ($commandName in $Name) {
        if (-not (Test-WUCommand -Name $commandName)) {
            throw "Command '$commandName' is not available."
        }
    }
}
