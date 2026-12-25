BeforeAll {
    . (Join-Path -Path $PSScriptRoot -ChildPath '../TestBootstrap.ps1')
}

Describe 'Get-WURustVersion' {
    BeforeEach {
        # A stub of the GitHub API: 150 tags over two pages, plus the latest release.
        Mock Invoke-RestMethod -ModuleName PSWinUtil -ParameterFilter { $Uri -like '*/tags?*' } {
            $page = [int]([regex]::Match($Uri, 'page=(\d+)$').Groups[1].Value)
            $all = @(
                for ($minor = 150; $minor -ge 1; $minor--) { [pscustomobject]@{ name = "1.$minor.0" } }
            )
            $all[1] = [pscustomobject]@{ name = '1.149.0-beta.1' }
            $all[2] = [pscustomobject]@{ name = 'release-1.148' }
            , @($all | Select-Object -Skip (($page - 1) * 100) -First 100)
        }
        Mock Invoke-RestMethod -ModuleName PSWinUtil -ParameterFilter { $Uri -like '*/releases/latest' } {
            [pscustomobject]@{ tag_name = '1.150.0' }
        }
    }

    It 'returns stable versions from every page and skips other tags' {
        $versions = @(Get-WURustVersion)

        $versions | Should -HaveCount 148
        $versions[0] | Should -BeExactly '1.150.0'
        $versions | Should -Not -Contain '1.149.0-beta.1'
        $versions | Should -Not -Contain 'release-1.148'
        $versions[-1] | Should -BeExactly '1.1.0'
    }

    It 'returns the latest release with Latest' {
        Get-WURustVersion -Latest | Should -BeExactly '1.150.0'
    }
}

Describe 'Get-WUSshPrivateKeyFile' {
    BeforeEach {
        $script:SshDirectory = Join-Path -Path $TestDrive -ChildPath ".ssh $([guid]::NewGuid())"
        New-Item -Path $script:SshDirectory -ItemType Directory | Out-Null
        $files = @{
            'id_ed25519' = "-----BEGIN OPENSSH PRIVATE KEY-----`nb3BlbnNzaC1rZXktdjE=`n-----END OPENSSH PRIVATE KEY-----`n"
            'id_rsa_legacy' = "-----BEGIN RSA PRIVATE KEY-----`nMIIEow==`n-----END RSA PRIVATE KEY-----`n"
            'pkcs8.pem' = "-----BEGIN PRIVATE KEY-----`nMIIEvQ==`n-----END PRIVATE KEY-----`n"
            'putty.ppk' = "PuTTY-User-Key-File-3: ssh-ed25519`nEncryption: none`n"
            'id_ed25519.pub' = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5 user@example`n"
            'known_hosts' = "github.com ssh-ed25519 AAAAC3NzaC1lZDI1NTE5`n"
            'config' = "Host example`n  IdentityFile ~/.ssh/id_ed25519`n"
            'empty' = ''
        }
        foreach ($name in $files.Keys) {
            [IO.File]::WriteAllText((Join-Path -Path $script:SshDirectory -ChildPath $name), $files[$name])
        }
    }

    It 'returns only files that start like a private key' {
        @(Get-WUSshPrivateKeyFile -LiteralPath $script:SshDirectory | ForEach-Object Name | Sort-Object) |
            Should -Be @('id_ed25519', 'id_rsa_legacy', 'pkcs8.pem', 'putty.ppk')
    }

    It 'skips a file link even when it points to a private key' {
        $outside = Join-Path -Path $TestDrive -ChildPath "outside $([guid]::NewGuid())"
        New-Item -Path $outside -ItemType Directory | Out-Null
        [IO.File]::WriteAllText((Join-Path -Path $outside -ChildPath 'key'), "-----BEGIN OPENSSH PRIVATE KEY-----`n")
        New-Item -Path (Join-Path -Path $script:SshDirectory -ChildPath 'linked') -ItemType HardLink -Value (Join-Path -Path $outside -ChildPath 'key') | Out-Null
        $junction = Join-Path -Path $script:SshDirectory -ChildPath 'linked directory'
        New-Item -Path $junction -ItemType Junction -Value $outside | Out-Null

        $names = @(Get-WUSshPrivateKeyFile -LiteralPath $script:SshDirectory | ForEach-Object Name)

        # A hard link is an ordinary file, so it is reported; a directory link is not followed.
        $names | Should -Contain 'linked'
        $names | Should -Not -Contain 'linked directory'
    }
}

Describe 'SSH agent and Corepack commands' {
    BeforeEach {
        # A fake ssh-add that remembers the keys it was given and their lifetimes.
        $script:AgentKeys = [Collections.Generic.List[pscustomobject]]::new()
        $script:CorepackEnabled = $false
        Mock Invoke-WUNativeCommand -ModuleName PSWinUtil -ParameterFilter { $Command -eq 'ssh-add.exe' } {
            $lifetime = if ($ArgumentList[0] -eq '-t') { [int]$ArgumentList[1] } else { $null }
            $script:AgentKeys.Add([pscustomobject]@{ Path = $ArgumentList[-1]; Lifetime = $lifetime })
        }
        Mock Invoke-WUNativeCommand -ModuleName PSWinUtil -ParameterFilter { $Command -eq 'corepack.cmd' } {
            if ($ArgumentList -contains 'enable') { $script:CorepackEnabled = $true }
        }
        $script:Key = Join-Path -Path $TestDrive -ChildPath 'id ed25519'
        [IO.File]::WriteAllText($script:Key, "-----BEGIN OPENSSH PRIVATE KEY-----`n")
    }

    It 'adds a key <Case>' -ForEach @(
        @{ Case = 'without a lifetime'; Parameters = @{}; Lifetime = $null }
        @{ Case = 'for one second'; Parameters = @{ LifetimeSeconds = 1 }; Lifetime = 1 }
    ) {
        Add-WUSshKey -LiteralPath $script:Key @Parameters

        $script:AgentKeys | Should -HaveCount 1
        $script:AgentKeys[0].Path | Should -Be $script:Key
        $script:AgentKeys[0].Lifetime | Should -Be $Lifetime
    }

    It 'refuses a directory and a zero lifetime' {
        { Add-WUSshKey -LiteralPath $TestDrive } | Should -Throw '*private key file*'
        { Add-WUSshKey -LiteralPath $script:Key -LifetimeSeconds 0 } | Should -Throw
        $script:AgentKeys | Should -HaveCount 0
    }

    It 'enables Corepack' {
        Enable-WUNodeCorepack

        $script:CorepackEnabled | Should -BeTrue
    }

    It 'changes nothing with WhatIf' {
        Add-WUSshKey -LiteralPath $script:Key -WhatIf
        Enable-WUNodeCorepack -WhatIf

        $script:AgentKeys | Should -HaveCount 0
        $script:CorepackEnabled | Should -BeFalse
    }
}
