function Stop-WUAndroidEmulator {
    <#
    .SYNOPSIS
    Stops a running Android emulator by its ADB serial.

    .DESCRIPTION
    Stops a running Android emulator by its ADB serial.

    .PARAMETER Serial
    Specifies the ADB device serial.

    .EXAMPLE
    Stop-WUAndroidEmulator -Serial emulator-5554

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
