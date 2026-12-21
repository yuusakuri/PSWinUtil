function Set-WUPnpmStoreDirectory {
    <#
    .SYNOPSIS
    Sets the pnpm store location for a user or a project.

    .DESCRIPTION
    Sets the pnpm store location for a user or a project.

    .PARAMETER LiteralPath
    Specifies a file system path without wildcard expansion.

    .PARAMETER Location
    Selects the global user configuration or current project configuration.

    .EXAMPLE
    Set-WUPnpmStoreDirectory -LiteralPath '.\example.txt'

    Sets the pnpm store location for a user or a project.
    #>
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
    [void](Invoke-WUNativeCommand -Command 'pnpm.cmd' -ArgumentList @('config', 'set', 'store-dir', $path, "--location=$configurationLocation") -WhatIf:$false -Confirm:$false -ErrorAction Stop)
}
