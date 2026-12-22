function Enable-WUGoogleJapaneseInput {
    <#
    .SYNOPSIS
    Adds Google Japanese Input for the current user.

    .DESCRIPTION
    Adds Google Japanese Input for the current user.

    .PARAMETER SetDefault
    Makes Google Japanese Input the default input method.

    .EXAMPLE
    Enable-WUGoogleJapaneseInput

    Adds Google Japanese Input for the current user.
    #>
    [CmdletBinding(SupportsShouldProcess = $true)]
    param(
        [switch]$SetDefault
    )

    if (-not $PSCmdlet.ShouldProcess('Google Japanese Input', 'Adds Google Japanese Input for the current user')) {
        return
    }

    $tip = '{D5A86FD5-5308-47EA-AD16-9C4EB160EC3C}'
    $inputProfile = '{773EB24E-CA1D-4B1B-B420-FA985BB0B80D}'
    $registered = "Registry::HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\CTF\TIP\$tip\LanguageProfile\0x00000411\$inputProfile"
    if (-not (Test-Path -LiteralPath $registered)) {
        throw 'Install Google Japanese Input before registering its input method.'
    }
    $languages = Get-WinUserLanguageList -ErrorAction Stop
    $japanese = $languages | Where-Object { $_.LanguageTag -in 'ja', 'ja-JP' } | Select-Object -First 1
    if (-not $japanese) {
        $japanese = (New-WinUserLanguageList -Language 'ja-JP' -ErrorAction Stop)[0]
        $languages.Add($japanese)
    }
    $inputMethod = "0411:$tip$inputProfile"
    if ($inputMethod -notin $japanese.InputMethodTips) {
        $japanese.InputMethodTips.Add($inputMethod)
        Set-WinUserLanguageList -LanguageList $languages -Force -ErrorAction Stop
    }
    if ($SetDefault) {
        Set-WinDefaultInputMethodOverride -InputTip $inputMethod -ErrorAction Stop
    }
}
