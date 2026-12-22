function Get-WUAndroidDevice {
    <#
    .SYNOPSIS
    Gets Android hardware profile IDs that can be used to create virtual devices.

    .DESCRIPTION
    The Get-WUAndroidDevice cmdlet gets the hardware profile IDs available to the Android SDK tools. A hardware profile describes a device configuration, such as a Pixel phone, for an AVD.

    .PARAMETER Connected
    Lists devices known to ADB, including their connection state.

    .PARAMETER First
    Returns the first device that is ready for ADB commands.

    .EXAMPLE
    Get-WUAndroidDevice

    Lists the available Android hardware profile IDs.

    .INPUTS
    None

    .OUTPUTS
    System.String, System.Management.Automation.PSCustomObject
    #>
    [CmdletBinding()]
    [OutputType([string], [pscustomobject])]
    param(
        [switch]$Connected,

        [switch]$First
    )

    if ($First) {
        Get-WUConnectedAndroidDevice | Where-Object State -EQ 'device' | Select-Object -First 1
        return
    }
    if ($Connected) {
        Get-WUConnectedAndroidDevice
        return
    }

    Assert-WUCommand -Name 'avdmanager.bat'

    $result = Invoke-WUNativeCommand -Command 'avdmanager.bat' -ArgumentList @('list', 'device', '-c') -CaptureOutput -WhatIf:$false -ErrorAction Stop

    $result.StandardOutput | Split-WUNewLine | ForEach-Object { $_.Trim() } |
        Where-Object { -not [string]::IsNullOrWhiteSpace($_) }
}
