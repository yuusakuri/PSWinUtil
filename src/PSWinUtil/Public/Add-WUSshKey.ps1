function Add-WUSshKey {
    <#
    .SYNOPSIS
    Adds an existing private key to the SSH agent.

    .DESCRIPTION
    Adds an existing private key to the SSH agent.

    .PARAMETER LiteralPath
    Specifies a file system path without wildcard expansion.

    .PARAMETER LifetimeSeconds
    Specifies the maximum key lifetime in the SSH agent.

    .EXAMPLE
    Add-WUSshKey -LiteralPath '.\example.txt'

    Adds an existing private key to the SSH agent.
    #>
    [CmdletBinding(SupportsShouldProcess = $true)]
    param(
        [Parameter(Mandatory = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$LiteralPath,

        [ValidateRange(1, 2147483647)]
        [int]$LifetimeSeconds
    )

    if (-not $PSCmdlet.ShouldProcess($LiteralPath, 'Adds an existing private key to the SSH agent')) {
        return
    }

    $file = Get-Item -LiteralPath $LiteralPath -ErrorAction Stop
    if ($file.PSIsContainer) { throw 'Specify a private key file.' }
    $arguments = @($file.FullName)
    if ($LifetimeSeconds) { $arguments = @('-t', [string]$LifetimeSeconds) + $arguments }
    [void](Invoke-WUNativeCommand -Command 'ssh-add.exe' -ArgumentList $arguments -WhatIf:$false -Confirm:$false -ErrorAction Stop)
}
