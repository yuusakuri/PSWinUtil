BeforeAll {
    . (Join-Path -Path $PSScriptRoot -ChildPath '../TestBootstrap.ps1')
}

Describe 'New-WUSshKey' {
    BeforeEach {
        Mock -CommandName Invoke-WUNativeCommand -ModuleName PSWinUtil -MockWith {
            InModuleScope -ModuleName PSWinUtil -Parameters @{ Arguments = $ArgumentList } {
                $script:CapturedSshArguments = @($Arguments)
            }
            $fileIndex = [array]::IndexOf([object[]]$ArgumentList, '-f') + 1
            $keyPath = [string]$ArgumentList[$fileIndex]
            [System.IO.File]::WriteAllText($keyPath, 'private key')
            [System.IO.File]::WriteAllText("$keyPath.pub", 'public key')
            [PSWinUtil.NativeCommandResult]::new($true, 0, '', '')
        }
    }

    It 'does not create a key with WhatIf' {
        $keyPath = Join-Path -Path $TestDrive -ChildPath 'new-key'

        New-WUSshKey -Path $keyPath -WhatIf

        Test-Path -LiteralPath $keyPath | Should -BeFalse
    }

    It 'requires Force when a key file exists' {
        $keyPath = Join-Path -Path $TestDrive -ChildPath 'existing-key'
        [System.IO.File]::WriteAllText($keyPath, 'key')

        { New-WUSshKey -Path $keyPath -WhatIf } | Should -Throw '*Use Force*'
    }

    It 'preserves existing keys when ssh-keygen is unavailable' {
        $keyPath = Join-Path -Path $TestDrive -ChildPath 'existing-key'
        [System.IO.File]::WriteAllText($keyPath, 'private key')
        [System.IO.File]::WriteAllText("$keyPath.pub", 'public key')
        Mock -CommandName Get-Command -ModuleName PSWinUtil -MockWith {
            throw 'ssh-keygen.exe was not found.'
        } -ParameterFilter { $Name -eq 'ssh-keygen.exe' }

        { New-WUSshKey -Path $keyPath -Force } | Should -Throw '*ssh-keygen.exe was not found*'

        [System.IO.File]::ReadAllText($keyPath) | Should -Be 'private key'
        [System.IO.File]::ReadAllText("$keyPath.pub") | Should -Be 'public key'
        Should -Invoke -CommandName Invoke-WUNativeCommand -ModuleName PSWinUtil -Times 0 -Exactly
    }

    It 'passes the selected arguments to ssh-keygen' {
        $keyPath = Join-Path -Path $TestDrive -ChildPath 'generated-key'

        $result = New-WUSshKey -Path $keyPath -Type rsa -Bits 3072 -Comment 'test comment' -Passphrase 'test passphrase'
        $capturedArguments = InModuleScope -ModuleName PSWinUtil { $script:CapturedSshArguments }

        $result.FullName | Should -Be $keyPath
        $capturedArguments -join '|' | Should -Be "-q|-t|rsa|-b|3072|-C|test comment|-N|test passphrase|-f|$keyPath"
    }

    It 'preserves empty comment and passphrase arguments' {
        $keyPath = Join-Path -Path $TestDrive -ChildPath 'empty-arguments-key'

        $null = New-WUSshKey -Path $keyPath
        $capturedArguments = InModuleScope -ModuleName PSWinUtil { $script:CapturedSshArguments }
        $expectedArguments = '-q|-t|ecdsa|-b|384|-C||-N||-f|{0}' -f $keyPath

        $capturedArguments -join '|' | Should -Be $expectedArguments
    }

    It 'creates a 3072-bit RSA key by default' {
        $keyPath = Join-Path -Path $TestDrive -ChildPath 'default-rsa-key'

        $null = New-WUSshKey -Path $keyPath -Type rsa
        $capturedArguments = InModuleScope -ModuleName PSWinUtil { $script:CapturedSshArguments }

        $capturedArguments -join '|' | Should -Be "-q|-t|rsa|-b|3072|-C||-N||-f|$keyPath"
    }

    It 'rejects the deprecated key type <_>' -ForEach 'dsa', 'ed25519', 'ecdsa-sk', 'ed25519-sk' {
        { New-WUSshKey -Path (Join-Path -Path $TestDrive -ChildPath 'deprecated-key') -Type $_ } |
            Should -Throw -ErrorId 'ParameterArgumentValidationError,New-WUSshKey'
    }

    It 'creates a 521-bit ECDSA key' {
        $keyPath = Join-Path -Path $TestDrive -ChildPath 'p521-key'

        $null = New-WUSshKey -Path $keyPath -Bits 521
        $capturedArguments = InModuleScope -ModuleName PSWinUtil { $script:CapturedSshArguments }

        $capturedArguments -join '|' | Should -Be "-q|-t|ecdsa|-b|521|-C||-N||-f|$keyPath"
    }

    It 'rejects a <Bits>-bit <Type> key without replacing the existing key' -ForEach @(
        @{ Type = 'ecdsa'; Bits = 383 }
        @{ Type = 'ecdsa'; Bits = 385 }
        @{ Type = 'ecdsa'; Bits = 520 }
        @{ Type = 'ecdsa'; Bits = 522 }
        @{ Type = 'rsa'; Bits = 3071 }
    ) {
        $keyPath = Join-Path -Path $TestDrive -ChildPath 'weak-key'
        [System.IO.File]::WriteAllText($keyPath, 'private key')

        { New-WUSshKey -Path $keyPath -Type $Type -Bits $Bits -Force } | Should -Throw 'Bits must be*'

        [System.IO.File]::ReadAllText($keyPath) | Should -Be 'private key'
    }

    It 'reports ssh-keygen failures' {
        Mock -CommandName Invoke-WUNativeCommand -ModuleName PSWinUtil -MockWith {
            throw 'ssh-keygen.exe failed: failure details'
        }
        $keyPath = Join-Path -Path $TestDrive -ChildPath 'failed-key'

        { New-WUSshKey -Path $keyPath } |
            Should -Throw '*failure details*'
    }
}

Describe 'Edit-WUSshKey' {
    BeforeEach {
        Mock -CommandName Invoke-WUNativeCommand -ModuleName PSWinUtil -MockWith {
            InModuleScope -ModuleName PSWinUtil -Parameters @{ Arguments = $ArgumentList } {
                $script:CapturedSshArguments = @($Arguments)
            }
            [PSWinUtil.NativeCommandResult]::new($true, 0, '', '')
        }
    }

    It 'does not edit a key with WhatIf' {
        $keyPath = Join-Path -Path $TestDrive -ChildPath 'edit-key'
        [System.IO.File]::WriteAllText($keyPath, 'key')

        Edit-WUSshKey -KeyPath $keyPath -CurrentPassphrase '' -Comment 'new comment' -WhatIf

        [System.IO.File]::ReadAllText($keyPath) | Should -Be 'key'
    }

    It 'uses the comment edit arguments' {
        $keyPath = Join-Path -Path $TestDrive -ChildPath 'comment-key'
        [System.IO.File]::WriteAllText($keyPath, 'key')

        $result = Edit-WUSshKey -KeyPath $keyPath -CurrentPassphrase 'current value' -Comment 'updated value'
        $capturedArguments = InModuleScope -ModuleName PSWinUtil { $script:CapturedSshArguments }

        $result.FullName | Should -Be $keyPath
        $capturedArguments -join '|' | Should -Be "-q|-c|-P|current value|-C|updated value|-f|$keyPath"
    }

    It 'preserves empty passphrase arguments' {
        $keyPath = Join-Path -Path $TestDrive -ChildPath 'empty-passphrase-key'
        [System.IO.File]::WriteAllText($keyPath, 'key')

        $null = Edit-WUSshKey -KeyPath $keyPath -CurrentPassphrase '' -NewPassphrase ''
        $capturedArguments = InModuleScope -ModuleName PSWinUtil { $script:CapturedSshArguments }
        $expectedArguments = '-q|-p|-P||-N||-f|{0}' -f $keyPath

        $capturedArguments -join '|' | Should -Be $expectedArguments
    }

    It 'preserves an empty comment argument' {
        $keyPath = Join-Path -Path $TestDrive -ChildPath 'empty-comment-key'
        [System.IO.File]::WriteAllText($keyPath, 'key')

        $null = Edit-WUSshKey -KeyPath $keyPath -CurrentPassphrase 'current value' -Comment ''
        $capturedArguments = InModuleScope -ModuleName PSWinUtil { $script:CapturedSshArguments }
        $expectedArguments = '-q|-c|-P|current value|-C||-f|{0}' -f $keyPath

        $capturedArguments -join '|' | Should -Be $expectedArguments
    }

    It 'uses LiteralPath without wildcard interpretation' {
        $keyPath = Join-Path -Path $TestDrive -ChildPath 'literal[1]-key'
        [System.IO.File]::WriteAllText($keyPath, 'key')
        $parameters = @{
            LiteralPath = $keyPath
            CurrentPassphrase = ''
            Comment = 'updated value'
        }

        $result = Edit-WUSshKey @parameters

        $result.FullName | Should -Be $keyPath
    }
}

Describe 'Start-WUPSScriptAsAdmin' {
    BeforeEach {
        Mock -CommandName Start-Process -ModuleName PSWinUtil -MockWith {}
    }

    It 'builds an encoded elevated script invocation' {
        $scriptFile = Join-Path -Path $TestDrive -ChildPath "script's.ps1"
        [System.IO.File]::WriteAllText($scriptFile, "param([string]`$Value)`n")

        Start-WUPSScriptAsAdmin -Path $scriptFile -ArgumentList 'value with spaces', "quote'value", ''

        $quotedScriptFile = ConvertTo-WUPSStringLiteral -InputObject $scriptFile
        $expectedCommand = "& $quotedScriptFile 'value with spaces' 'quote''value' ''"

        Should -Invoke -CommandName Start-Process -ModuleName PSWinUtil -Times 1 -Exactly -ParameterFilter {
            $FilePath -eq 'powershell.exe' -and
            $Verb -eq 'RunAs' -and
            ($ArgumentList | Select-Object -First 1) -eq '-NoProfile' -and
            $ArgumentList[1] -eq '-EncodedCommand' -and
            [System.Text.Encoding]::Unicode.GetString([Convert]::FromBase64String($ArgumentList[2])) -eq $expectedCommand
        }
    }

    It 'does not start a process with WhatIf' {
        $scriptFile = Join-Path -Path $TestDrive -ChildPath 'what-if.ps1'
        [System.IO.File]::WriteAllText($scriptFile, "Get-Item -Path .`n")

        Start-WUPSScriptAsAdmin -Path $scriptFile -WhatIf

        Should -Invoke -CommandName Start-Process -ModuleName PSWinUtil -Times 0 -Exactly
    }

    It 'rejects a non-ps1 file' {
        $scriptFile = Join-Path -Path $TestDrive -ChildPath 'script.txt'
        [System.IO.File]::WriteAllText($scriptFile, 'Get-Item -Path .')

        { Start-WUPSScriptAsAdmin -Path $scriptFile } | Should -Throw '*.ps1 extension*'
    }

    It 'uses LiteralPath without wildcard interpretation' {
        $scriptFile = Join-Path -Path $TestDrive -ChildPath 'script[1].ps1'
        [System.IO.File]::WriteAllText($scriptFile, "Get-Item -Path .`n")

        Start-WUPSScriptAsAdmin -LiteralPath $scriptFile -WhatIf

        Should -Invoke -CommandName Start-Process -ModuleName PSWinUtil -Times 0 -Exactly
    }
}
