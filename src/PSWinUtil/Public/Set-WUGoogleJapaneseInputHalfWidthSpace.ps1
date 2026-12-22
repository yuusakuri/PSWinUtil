function Set-WUGoogleJapaneseInputHalfWidthSpace {
    <#
    .SYNOPSIS
    Sets the space character width for Google Japanese Input.

    .DESCRIPTION
    Sets the space character width for Google Japanese Input.

    .PARAMETER Mode
    Selects half-width spaces, full-width spaces, or the current input mode.

    .PARAMETER LiteralPath
    Specifies a file system path without wildcard expansion.

    .PARAMETER StopConverter
    Stops the current session converter before writing the file. The converter starts on next use.

    .EXAMPLE
    Set-WUGoogleJapaneseInputHalfWidthSpace

    Sets the space character width for Google Japanese Input.
    #>
    [CmdletBinding(SupportsShouldProcess = $true)]
    param(
        [ValidateSet('HalfWidth', 'FullWidth', 'InputMode')]
        [string]$Mode = 'HalfWidth',

        [ValidateNotNullOrEmpty()]
        [string]$LiteralPath = (Join-Path -Path $HOME -ChildPath 'AppData\LocalLow\Google\Google Japanese Input\config1.db'),

        [switch]$StopConverter
    )

    if (-not $PSCmdlet.ShouldProcess($LiteralPath, 'Sets the space character width for Google Japanese Input')) {
        return
    }

    $value = @{ HalfWidth = 2; FullWidth = 1; InputMode = 0 }[$Mode]
    Set-WUGoogleJapaneseInputSetting -LiteralPath $LiteralPath -Field 47 -Value $value -StopConverter:$StopConverter
}
