function Disable-WUSleep {
    <#
    .SYNOPSIS
    Disables automatic sleep for the selected power sources.

    .EXAMPLE
    Disable-WUSleep -PowerSource AC

    .DESCRIPTION
    Disables automatic sleep for the selected power sources.

    .PARAMETER PowerSource
    Selects AC power, battery power, or both.
    #>
    [CmdletBinding(SupportsShouldProcess = $true)]
    param(
        [ValidateSet('AC', 'Battery', 'Both')]
        [string]$PowerSource = 'Both'
    )

    if (-not $PSCmdlet.ShouldProcess($PowerSource, 'Disables automatic sleep for the selected power sources')) {
        return
    }

    $Minutes = 0
    $settings = switch ($PowerSource) {
        'AC' { 'standby-timeout-ac' }
        'Battery' { 'standby-timeout-dc' }
        'Both' { 'standby-timeout-ac'; 'standby-timeout-dc' }
    }
    foreach ($setting in $settings) {
        [void](Invoke-WUNativeCommand -Command 'powercfg.exe' -ArgumentList @('/change', $setting, [string]$Minutes) -WhatIf:$false -Confirm:$false -ErrorAction Stop)
    }
}
