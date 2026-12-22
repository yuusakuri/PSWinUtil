function Enable-WUSleep {
    <#
    .SYNOPSIS
    Enables automatic sleep for the selected power sources.

    .EXAMPLE
    Enable-WUSleep -PowerSource AC -Minutes 60

    .DESCRIPTION
    Enables automatic sleep for the selected power sources.

    .PARAMETER PowerSource
    Selects AC power, battery power, or both.

    .PARAMETER Minutes
    Specifies the idle time in minutes.
    #>
    [CmdletBinding(SupportsShouldProcess = $true)]
    param(
        [ValidateSet('AC', 'Battery', 'Both')]
        [string]$PowerSource = 'Both',

        [ValidateRange(1, 1440)]
        [int]$Minutes = 30
    )

    if (-not $PSCmdlet.ShouldProcess($PowerSource, 'Enables automatic sleep for the selected power sources')) {
        return
    }

    $settings = switch ($PowerSource) {
        'AC' { 'standby-timeout-ac' }
        'Battery' { 'standby-timeout-dc' }
        'Both' { 'standby-timeout-ac'; 'standby-timeout-dc' }
    }
    foreach ($setting in $settings) {
        [void](Invoke-WUNativeCommand -Command 'powercfg.exe' -ArgumentList @('/change', $setting, [string]$Minutes) -WhatIf:$false -Confirm:$false -ErrorAction Stop)
    }
}
