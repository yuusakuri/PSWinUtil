function Get-WUJfrogConfig {
    [CmdletBinding()]
    [OutputType([string])]
    param()

    $result = Invoke-WUNativeCommand -Command 'jf.exe' -ArgumentList @('config', 'show') -CaptureOutput -WhatIf:$false -Confirm:$false -ErrorAction Stop
    $result.StandardOutput
}
