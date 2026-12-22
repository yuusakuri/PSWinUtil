function Set-WUWindowsAnimation {
    <#
    .SYNOPSIS
    Sets client-area animations for Windows applications.

    .DESCRIPTION
    Sets client-area animations for Windows applications.

    .PARAMETER Enabled
    Specifies whether the setting is enabled.

    .EXAMPLE
    Set-WUWindowsAnimation -Enabled $true

    Sets client-area animations for Windows applications.
    #>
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
