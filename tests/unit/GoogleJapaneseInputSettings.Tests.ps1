BeforeAll {
    . (Join-Path -Path $PSScriptRoot -ChildPath '../TestBootstrap.ps1')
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

    It 'chooses the MS-IME keymap by default' {
        [IO.File]::WriteAllBytes($script:ConfigPath, [byte[]]@(0xc8, 2, 1, 8, 9))

        Set-WUGoogleJapaneseInputKeymap -LiteralPath $script:ConfigPath

        # Field 41 is the keymap style, and value 2 selects MS-IME.
        [BitConverter]::ToString([IO.File]::ReadAllBytes($script:ConfigPath)) | Should -BeExactly '08-09-C8-02-02'
    }

    It 'changes no byte and creates no backup when <Command> runs with WhatIf' -ForEach @(
        @{ Command = 'Set-WUGoogleJapaneseInputHalfWidthSpace' }
        @{ Command = 'Set-WUGoogleJapaneseInputKeymap' }
    ) {
        $original = [byte[]]@(0xf8, 2, 1, 0xc8, 2, 1, 8, 9)
        [IO.File]::WriteAllBytes($script:ConfigPath, $original)

        & $Command -LiteralPath $script:ConfigPath -WhatIf

        [BitConverter]::ToString([IO.File]::ReadAllBytes($script:ConfigPath)) | Should -BeExactly ([BitConverter]::ToString($original))
        @(Get-ChildItem -LiteralPath $script:ConfigDirectory -Filter '*.bak' -File) | Should -HaveCount 0
    }

    It 'preserves a truncated file without creating a backup' {
        $original = [byte[]]@(0xca, 2, 5, 8)
        [IO.File]::WriteAllBytes($script:ConfigPath, $original)

        { Set-WUGoogleJapaneseInputKeymap -LiteralPath $script:ConfigPath } | Should -Throw
        [BitConverter]::ToString([IO.File]::ReadAllBytes($script:ConfigPath)) | Should -BeExactly ([BitConverter]::ToString($original))
        @(Get-ChildItem -LiteralPath $script:ConfigDirectory -Filter '*.bak' -File) | Should -HaveCount 0
    }
}
