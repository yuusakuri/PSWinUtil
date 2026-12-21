function Stop-WUAndroidEmulator {
    <#
    .SYNOPSIS
    Stops a running Android emulator by its ADB serial.
    #>
    [CmdletBinding(SupportsShouldProcess = $true)]
    param(
        [Parameter(Mandatory = $true)]
        [ValidatePattern('^emulator-[0-9]+$')]
        [string]$Serial
    )

    if (-not $PSCmdlet.ShouldProcess($Serial, 'Stops a running Android emulator by its ADB serial')) {
        return
    }

    Invoke-WUAdbCommand -Device -Serial $Serial -ArgumentList @('emu', 'kill')
}
