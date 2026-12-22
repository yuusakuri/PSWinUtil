function Enable-WUNodeCorepack {
    <#
    .SYNOPSIS
    Enables Corepack package manager shims for Node.js.

    .DESCRIPTION
    Enables Corepack package manager shims for Node.js.

    .EXAMPLE
    Enable-WUNodeCorepack

    Enables Corepack package manager shims for Node.js.
    #>
    [CmdletBinding(SupportsShouldProcess = $true)]
    param()

    if (-not $PSCmdlet.ShouldProcess('Node.js Corepack', 'Enables Corepack package manager shims for Node.js')) {
        return
    }

    [void](Invoke-WUNativeCommand -Command 'corepack.cmd' -ArgumentList @('enable') -WhatIf:$false -Confirm:$false -ErrorAction Stop)
}
