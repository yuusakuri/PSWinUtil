function Set-WUPointerSpeed {
    <#
    .SYNOPSIS
    Sets the Windows pointer speed for a mouse or Precision Touchpad.

    .DESCRIPTION
    Sets the Windows pointer speed for a mouse or Precision Touchpad.

    .PARAMETER Speed
    Specifies the speed setting.

    .PARAMETER Device
    Selects the type of pointing device.

    .EXAMPLE
    Set-WUPointerSpeed -Speed 10

    Sets the Windows pointer speed for a mouse or Precision Touchpad.
    #>
    [CmdletBinding(SupportsShouldProcess = $true)]
    param(
        [Parameter(Mandatory = $true)]
        [ValidateRange(1, 20)]
        [uint32]$Speed,

        [ValidateSet('Mouse', 'PrecisionTouchpad')]
        [string]$Device = 'Mouse'
    )

    if (-not $PSCmdlet.ShouldProcess($Device, 'Sets the Windows pointer speed for a mouse or Precision Touchpad')) {
        return
    }

    if ($Device -eq 'Mouse') {
        Set-WUSystemParameter -Action 0x0071 -Value $Speed -ValueInPointer
        return
    }
    Set-WURegistryProperty -Path 'Registry::HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\PrecisionTouchPad' -Name CursorSpeed -Value $Speed -Type DWord -Confirm:$false -ErrorAction Stop
}
