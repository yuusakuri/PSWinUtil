function Get-WUVisualStudioCodeExtension {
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
