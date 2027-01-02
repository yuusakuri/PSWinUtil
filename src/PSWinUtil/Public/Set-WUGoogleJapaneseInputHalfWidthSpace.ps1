function Set-WUGoogleJapaneseInputHalfWidthSpace {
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
