function Set-WUGoogleJapaneseInputKeymap {
    [CmdletBinding(SupportsShouldProcess = $true)]
    param(
        [ValidateSet('MsIme', 'Atok', 'Kotoeri', 'Custom')]
        [string]$Keymap = 'MsIme',

        [ValidateNotNullOrEmpty()]
        [string]$LiteralPath = (Join-Path -Path $HOME -ChildPath 'AppData\LocalLow\Google\Google Japanese Input\config1.db'),

        [switch]$StopConverter
    )

    if (-not $PSCmdlet.ShouldProcess($LiteralPath, 'Selects the keymap used by Google Japanese Input')) {
        return
    }

    $value = @{ MsIme = 2; Atok = 1; Kotoeri = 3; Custom = 0 }[$Keymap]
    Set-WUGoogleJapaneseInputSetting -LiteralPath $LiteralPath -Field 41 -Value $value -StopConverter:$StopConverter
}
