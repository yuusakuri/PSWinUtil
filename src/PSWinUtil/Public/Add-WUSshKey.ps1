function Add-WUSshKey {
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
