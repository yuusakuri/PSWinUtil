function Set-WUKeyboardRepeat {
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
