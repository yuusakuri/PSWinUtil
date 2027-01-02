$sshKeygenAvailable = $null -ne (
    Get-Command -Name 'ssh-keygen.exe' -CommandType Application -ErrorAction SilentlyContinue
)

BeforeAll {
    . (Join-Path -Path $PSScriptRoot -ChildPath '../TestBootstrap.ps1')
}

Describe 'SSH key integration' -Skip:(-not $sshKeygenAvailable) {
    It 'changes a passphrase and preserves the key after an incorrect passphrase' {
        $keyPath = Join-Path $TestDrive 'passphrase key[1]'
        New-WUSshKey -Path $keyPath -Passphrase 'old secret' | Out-Null
        $publicKey = [IO.File]::ReadAllText("$keyPath.pub")
        $before = [Convert]::ToBase64String([IO.File]::ReadAllBytes($keyPath))
        { Edit-WUSshKey -LiteralPath $keyPath -CurrentPassphrase wrong -NewPassphrase 'new secret' } | Should -Throw
        [Convert]::ToBase64String([IO.File]::ReadAllBytes($keyPath)) | Should -Be $before
        Edit-WUSshKey -LiteralPath $keyPath -CurrentPassphrase 'old secret' -NewPassphrase 'new secret' | Out-Null
        Edit-WUSshKey -LiteralPath $keyPath -CurrentPassphrase 'new secret' -NewPassphrase '' | Out-Null
        [IO.File]::ReadAllText("$keyPath.pub") | Should -Be $publicKey
    }

    It 'preserves existing keys on duplicate creation and Force WhatIf' {
        $keyPath = Join-Path $TestDrive 'preserved-key'
        New-WUSshKey -Path $keyPath | Out-Null
        $before = (Get-FileHash -LiteralPath $keyPath).Hash
        { New-WUSshKey -Path $keyPath } | Should -Throw '*already exists*'
        New-WUSshKey -Path $keyPath -Force -WhatIf
        (Get-FileHash -LiteralPath $keyPath).Hash | Should -Be $before
    }

    BeforeEach {
        $script:KeyPath = Join-Path -Path $TestDrive -ChildPath "key-$(New-WURandomString -Length 12)"
    }

    AfterEach {
        foreach ($pathToRemove in @($script:KeyPath, "$($script:KeyPath).pub")) {
            if (Test-Path -LiteralPath $pathToRemove) {
                Remove-Item -LiteralPath $pathToRemove -Force
            }
        }
    }

    It 'creates a private and public key' {
        $result = New-WUSshKey -Path $script:KeyPath -Comment 'integration test'

        $result.FullName | Should -Be $script:KeyPath
        Test-Path -LiteralPath $script:KeyPath -PathType Leaf | Should -BeTrue
        Test-Path -LiteralPath "$($script:KeyPath).pub" -PathType Leaf | Should -BeTrue
        [System.IO.File]::ReadAllText("$($script:KeyPath).pub") | Should -Match '^ecdsa-sha2-nistp384 '
    }

    It 'changes a key comment' {
        $null = New-WUSshKey -Path $script:KeyPath -Comment 'first comment'

        $result = Edit-WUSshKey -KeyPath $script:KeyPath -CurrentPassphrase '' -Comment 'updated comment'

        $result.FullName | Should -Be $script:KeyPath
        [System.IO.File]::ReadAllText("$($script:KeyPath).pub").TrimEnd() | Should -Match ' updated comment$'
    }
}
