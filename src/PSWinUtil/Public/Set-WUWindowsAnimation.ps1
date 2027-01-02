function Set-WUWindowsAnimation {
    [CmdletBinding(SupportsShouldProcess = $true)]
    param(
        [Parameter(Mandatory = $true)]
        [bool]$Enabled
    )

    if (-not $PSCmdlet.ShouldProcess('client-area animation', 'Sets client-area animations for Windows applications')) {
        return
    }

    Set-WUSystemParameter -Action 0x1043 -Value ([uint32]$Enabled) -ValueInPointer
}
