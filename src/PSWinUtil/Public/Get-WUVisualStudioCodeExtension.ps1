function Get-WUVisualStudioCodeExtension {
    <#
    .SYNOPSIS
    Lists installed Visual Studio Code extensions.

    .DESCRIPTION
    Lists installed Visual Studio Code extensions.

    .PARAMETER ShowVersion
    Includes the installed extension version.

    .PARAMETER Insiders
    Uses Visual Studio Code Insiders.

    .EXAMPLE
    Get-WUVisualStudioCodeExtension

    Lists installed Visual Studio Code extensions.
    #>
    [CmdletBinding()]
    [OutputType([string])]
    param(
        [switch]$ShowVersion,

        [switch]$Insiders
    )

    $arguments = @('--list-extensions')
    if ($ShowVersion) { $arguments += '--show-versions' }
    $launcher = if ($Insiders) { 'code-insiders.cmd' } else { 'code.cmd' }
    $result = Invoke-WUNativeCommand -Command $launcher -ArgumentList $arguments -CaptureOutput -WhatIf:$false -Confirm:$false -ErrorAction Stop
    $result.StandardOutput | Split-WUNewLine | Where-Object { $_ }
}
