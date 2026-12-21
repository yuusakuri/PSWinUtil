BeforeAll {
    Import-Module (Join-Path -Path $PSScriptRoot -ChildPath '../../output/PSWinUtil/PSWinUtil.psd1') -Force
    if (-not ('PSWinUtil.GoogleJapaneseInputConfig' -as [type])) {
        Add-Type -Path (Join-Path $PSScriptRoot '../../src/PSWinUtil.Native/GoogleJapaneseInputConfig.cs') -ErrorAction Stop
    }
}

Describe 'Google Japanese Input configuration' {
    It 'keeps other fields and replaces the selected space width' {
        $data = [byte[]]@(0xf8, 2, 1, 0xca, 2, 2, 8, 9)
        $result = [PSWinUtil.GoogleJapaneseInputConfig]::SetEnum($data, 47, 2)
        [BitConverter]::ToString($result) | Should -Be 'CA-02-02-08-09-F8-02-02'
    }

    It 'rejects a truncated settings file' {
        { [PSWinUtil.GoogleJapaneseInputConfig]::SetEnum([byte[]]@(0xca, 2, 5, 8), 41, 2) } | Should -Throw
    }

    It 'chooses the Windows-style keymap by default' {
        Mock Set-WUGoogleJapaneseInputSetting -ModuleName PSWinUtil {}
        Set-WUGoogleJapaneseInputKeymap -LiteralPath (Join-Path $TestDrive 'config1.db')
        Should -Invoke Set-WUGoogleJapaneseInputSetting -ModuleName PSWinUtil -Times 1 -Exactly -ParameterFilter {
            $Field -eq 41 -and $Value -eq 2
        }
    }
}
