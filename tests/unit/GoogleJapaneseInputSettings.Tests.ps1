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

Describe 'Google Japanese Input settings file writes' {
    BeforeEach {
        $directory = New-Item -Path (Join-Path $TestDrive ([guid]::NewGuid().ToString('N'))) -ItemType Directory
        $script:ConfigPath = Join-Path $directory.FullName 'config1.db'
        $script:ConfigDirectory = $directory.FullName
        Mock Get-Process -ModuleName PSWinUtil {}
    }

    It 'updates both settings, preserves other fields, and backs up changes' {
        $original = [byte[]]@(0xf8, 2, 1, 0xc8, 2, 1, 8, 9)
        [IO.File]::WriteAllBytes($script:ConfigPath, $original)

        Set-WUGoogleJapaneseInputHalfWidthSpace -LiteralPath $script:ConfigPath
        Set-WUGoogleJapaneseInputKeymap -LiteralPath $script:ConfigPath -Keymap MsIme
        Set-WUGoogleJapaneseInputKeymap -LiteralPath $script:ConfigPath -Keymap MsIme

        [BitConverter]::ToString([IO.File]::ReadAllBytes($script:ConfigPath)) | Should -BeExactly '08-09-F8-02-02-C8-02-02'
        $backups = @(Get-ChildItem -LiteralPath $script:ConfigDirectory -Filter '*.bak' -File | Sort-Object Name)
        $backups | Should -HaveCount 2
        [BitConverter]::ToString([IO.File]::ReadAllBytes($backups[0].FullName)) | Should -BeExactly ([BitConverter]::ToString($original))
    }

    It 'preserves a truncated file without creating a backup' {
        $original = [byte[]]@(0xca, 2, 5, 8)
        [IO.File]::WriteAllBytes($script:ConfigPath, $original)

        { Set-WUGoogleJapaneseInputKeymap -LiteralPath $script:ConfigPath } | Should -Throw
        [BitConverter]::ToString([IO.File]::ReadAllBytes($script:ConfigPath)) | Should -BeExactly ([BitConverter]::ToString($original))
        @(Get-ChildItem -LiteralPath $script:ConfigDirectory -Filter '*.bak' -File) | Should -HaveCount 0
    }
}
