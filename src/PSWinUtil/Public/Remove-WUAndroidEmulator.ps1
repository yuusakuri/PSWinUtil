function Remove-WUAndroidEmulator {
    <#
    .SYNOPSIS
    Deletes a virtual device from the Android SDK.

    .DESCRIPTION
    Deletes a virtual device from the Android SDK.

    .PARAMETER Name
    Specifies the item name.

    .EXAMPLE
    Remove-WUAndroidEmulator -Name example

    Deletes a virtual device from the Android SDK.
    #>
    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    param(
        [Parameter(Mandatory = $true)]
        [ValidatePattern('^[a-zA-Z0-9][a-zA-Z0-9_.-]*$')]
        [string]$Name
    )

    if (-not $PSCmdlet.ShouldProcess($Name, 'Deletes a virtual device from the Android SDK')) {
        return
    }

    $running = @(Get-WUConnectedAndroidDevice | Where-Object { $_.Serial -like 'emulator-*' })
    foreach ($device in $running) {
        $avd = Invoke-WUAdbCommand -Device -Serial $device.Serial -ArgumentList @('emu', 'avd', 'name') -CaptureOutput
        if (($avd.StandardOutput | Split-WUNewLine | Select-Object -First 1) -eq $Name) {
            throw "Stop the running Android emulator before removing it: $Name"
        }
    }
    [void](Invoke-WUNativeCommand -Command 'avdmanager.bat' -ArgumentList @('delete', 'avd', '-n', $Name) -WhatIf:$false -Confirm:$false -ErrorAction Stop)
}
