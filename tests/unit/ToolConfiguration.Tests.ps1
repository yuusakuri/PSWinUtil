BeforeAll {
    Import-Module (Join-Path -Path $PSScriptRoot -ChildPath '../../output/PSWinUtil/PSWinUtil.psd1') -Force
}

Describe 'Developer tool configuration' {
    It 'exports Chrome data for an exact email match' {
        $chromeProfile = New-Item -Path (Join-Path $TestDrive 'Default') -ItemType Directory
        [IO.File]::WriteAllText((Join-Path $chromeProfile.FullName 'Preferences'), '{"account_info":[{"email":"dev@example.com"}],"urls":{"https://example.invalid/LogOn":{},"https://example.invalid/logon":{}}}')
        [IO.File]::WriteAllText((Join-Path $chromeProfile.FullName 'Bookmarks'), '{}')
        $destination = Join-Path $TestDrive 'export'
        @(Export-WUChromeUserData -Email 'dev@example.com' -UserDataPath $TestDrive -Destination $destination).Count | Should -Be 2
        Test-Path -LiteralPath (Join-Path $destination 'Default_bookmarks.json') | Should -BeTrue
    }

    It 'writes an SSH configuration before an existing wildcard host' {
        $config = Join-Path $TestDrive 'config'
        [IO.File]::WriteAllText($config, "Host *" + [Environment]::NewLine + '    Port 22')
        Set-WUSshConfig -HostAlias 'service' -Name 'Port' -Value '2222' -LiteralPath $config
        (Get-Content -LiteralPath $config -Raw) | Should -Match '(?s)Host service.*Port "2222".*Host \*'
    }

    It 'honors a managed host before global defaults with real OpenSSH' {
        $config = Join-Path $TestDrive 'global defaults'
        [IO.File]::WriteAllText($config, 'Port 22' + [Environment]::NewLine + 'User default')
        Update-WUSshConfig -HostAlias service -Option @{ Port = '2222'; User = 'DOMAIN\alice' } -LiteralPath $config

        $selected = Invoke-WUNativeCommand -Command 'ssh.exe' -ArgumentList @('-T', '-G', '-F', $config, 'service') -CaptureOutput -ErrorAction Stop
        $selected.StandardOutput | Should -Match '(?m)^port 2222\r?$'
        $selected.StandardOutput | Should -Match '(?m)^user DOMAIN\\alice\r?$'
        $default = Invoke-WUNativeCommand -Command 'ssh.exe' -ArgumentList @('-T', '-G', '-F', $config, 'other') -CaptureOutput -ErrorAction Stop
        $default.StandardOutput | Should -Match '(?m)^port 22\r?$'
        $default.StandardOutput | Should -Match '(?m)^user default\r?$'
    }

    It 'skips SSH writes under WhatIf' {
        $config = Join-Path $TestDrive 'preview'
        Enable-WUSshAutoAddKey -HostAlias 'service' -LiteralPath $config -WhatIf
        Test-Path -LiteralPath $config | Should -BeFalse
    }
}
