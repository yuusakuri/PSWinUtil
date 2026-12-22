function Set-WUSystemParameter {
    [Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSUseShouldProcessForStateChangingFunctions', '', Justification = 'The calling public commands evaluate ShouldProcess before using this interop function.')]
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [uint32]$Action,

        [uint32]$Value,

        [switch]$ValueInPointer
    )

    $pointer = [IntPtr]::Zero
    if ($ValueInPointer) {
        $pointer = [IntPtr]::new([long]$Value)
        $Value = 0
    }
    if (-not [PSWinUtil.SystemParameter]::Set($Action, $Value, $pointer, 3)) {
        throw [ComponentModel.Win32Exception]::new([Runtime.InteropServices.Marshal]::GetLastWin32Error())
    }
}
