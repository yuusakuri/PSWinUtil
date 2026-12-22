function Set-WUWheelScrollLines {
    <#
    .SYNOPSIS
    Sets the number of lines per mouse wheel step.

    .DESCRIPTION
    Sets the number of lines per mouse wheel step.

    .PARAMETER Lines
    Specifies the number of lines per wheel step.

    .EXAMPLE
    Set-WUWheelScrollLines -Lines 3

    Sets the number of lines per mouse wheel step.
    #>
    [Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSUseSingularNouns', '', Justification = 'This name describes the number of scroll lines.')]
    [CmdletBinding(SupportsShouldProcess = $true)]
    param(
        [Parameter(Mandatory = $true)]
        [ValidateRange(0, 100)]
        [uint32]$Lines
    )

    if (-not $PSCmdlet.ShouldProcess('mouse wheel', 'Sets the number of lines per mouse wheel step')) {
        return
    }

    Set-WUSystemParameter -Action 0x0069 -Value $Lines
}
