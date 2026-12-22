function Set-WUKeyboardRepeat {
    <#
    .SYNOPSIS
    Sets the Windows keyboard repeat delay and speed.

    .DESCRIPTION
    Sets the Windows keyboard repeat delay and speed.

    .PARAMETER Delay
    Specifies keyboard repeat delay from 0 to 3.

    .PARAMETER Speed
    Specifies the speed setting.

    .EXAMPLE
    Set-WUKeyboardRepeat -Delay 1 -Speed 10

    Sets the Windows keyboard repeat delay and speed.
    #>
    [CmdletBinding(SupportsShouldProcess = $true)]
    param(
        [Parameter(Mandatory = $true)]
        [ValidateRange(0, 3)]
        [uint32]$Delay,

        [Parameter(Mandatory = $true)]
        [ValidateRange(0, 31)]
        [uint32]$Speed
    )

    if (-not $PSCmdlet.ShouldProcess('keyboard', 'Sets the Windows keyboard repeat delay and speed')) {
        return
    }

    Set-WUSystemParameter -Action 0x0017 -Value $Delay
    Set-WUSystemParameter -Action 0x000B -Value $Speed
}
