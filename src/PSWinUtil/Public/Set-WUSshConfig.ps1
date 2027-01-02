function Set-WUSshConfig {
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
