function Set-WUPnpmStoreDirectory {
    [CmdletBinding(SupportsShouldProcess = $true)]
    param(
        [Parameter(Mandatory = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$LiteralPath,

        [ValidateSet('Global', 'Project')]
        [string]$Location = 'Global'
    )

    if (-not $PSCmdlet.ShouldProcess($LiteralPath, 'Sets the pnpm store location for a user or a project')) {
        return
    }

    $path = ConvertTo-WUFullPath -Path $LiteralPath
    $configurationLocation = $Location.ToLowerInvariant()
    $arguments = @('config', 'set', 'store-dir', $path, "--location=$configurationLocation")
    if ($Location -eq 'Project') {
        $arguments = @('--dir', (ConvertTo-WUFullPath -Path '.')) + $arguments
    }
    [void](Invoke-WUNativeCommand -Command 'pnpm.cmd' -ArgumentList $arguments -WhatIf:$false -Confirm:$false -ErrorAction Stop)
}
