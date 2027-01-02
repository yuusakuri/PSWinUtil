function Enable-WUSleep {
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
