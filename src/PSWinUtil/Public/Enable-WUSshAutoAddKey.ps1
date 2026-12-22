function Enable-WUSshAutoAddKey {
    <#
    .SYNOPSIS
    Configures OpenSSH to add an authentication key to the running agent on use.

    .DESCRIPTION
    Configures OpenSSH to add an authentication key to the running agent on use.

    .PARAMETER HostAlias
    Specifies one exact SSH host alias.

    .PARAMETER LiteralPath
    Specifies a file system path without wildcard expansion.

    .EXAMPLE
    Enable-WUSshAutoAddKey -HostAlias example

    Configures OpenSSH to add an authentication key to the running agent on use.
    #>
    [CmdletBinding(SupportsShouldProcess = $true)]
    param(
        [Parameter(Mandatory = $true)]
        [ValidatePattern('^[a-zA-Z0-9][a-zA-Z0-9_.-]*$')]
        [string]$HostAlias,

        [ValidateNotNullOrEmpty()]
        [string]$LiteralPath = (Join-Path -Path $HOME -ChildPath '.ssh\config')
    )

    if (-not $PSCmdlet.ShouldProcess($HostAlias, 'Configures OpenSSH to add an authentication key to the running agent on use')) {
        return
    }

    Set-WUSshConfig -HostAlias $HostAlias -Name AddKeysToAgent -Value 'yes' -LiteralPath $LiteralPath -WhatIf:$false -Confirm:$false
}
