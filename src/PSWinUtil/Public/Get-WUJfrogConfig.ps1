function Get-WUJfrogConfig {
    <#
    .SYNOPSIS
    Gets connection profiles from JFrog CLI.

    .DESCRIPTION
    Gets connection profiles from JFrog CLI.

    .EXAMPLE
    Get-WUJfrogConfig

    Gets connection profiles from JFrog CLI.
    #>
    [CmdletBinding()]
    [OutputType([string])]
    param()

    $result = Invoke-WUNativeCommand -Command 'jf.exe' -ArgumentList @('config', 'show') -CaptureOutput -WhatIf:$false -Confirm:$false -ErrorAction Stop
    $result.StandardOutput
}
