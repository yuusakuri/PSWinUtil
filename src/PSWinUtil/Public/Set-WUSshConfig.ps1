function Set-WUSshConfig {
    <#
    .SYNOPSIS
    Sets one supported SSH option for a host.

    .DESCRIPTION
    Sets one supported SSH option for a host.

    .PARAMETER HostAlias
    Specifies one exact SSH host alias.

    .PARAMETER Name
    Specifies the item name.

    .PARAMETER Value
    Specifies the SSH option value.

    .PARAMETER LiteralPath
    Specifies a file system path without wildcard expansion.

    .EXAMPLE
    Set-WUSshConfig -HostAlias example -Name Port -Value 2222

    Sets one supported SSH option for a host.
    #>
    [CmdletBinding(SupportsShouldProcess = $true)]
    param(
        [Parameter(Mandatory = $true)]
        [ValidatePattern('^[a-zA-Z0-9][a-zA-Z0-9_.-]*$')]
        [string]$HostAlias,

        [Parameter(Mandatory = $true)]
        [ValidateSet('HostName', 'User', 'Port', 'IdentityFile', 'IdentitiesOnly', 'AddKeysToAgent', 'ServerAliveInterval', 'ServerAliveCountMax')]
        [string]$Name,

        [Parameter(Mandatory = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$Value,

        [ValidateNotNullOrEmpty()]
        [string]$LiteralPath = (Join-Path -Path $HOME -ChildPath '.ssh\config')
    )

    if (-not $PSCmdlet.ShouldProcess("$HostAlias ($LiteralPath)", 'Sets one supported SSH option for a host')) {
        return
    }

    Update-WUSshConfig -HostAlias $HostAlias -Option @{ $Name = $Value } -LiteralPath $LiteralPath -WhatIf:$false -Confirm:$false
}
