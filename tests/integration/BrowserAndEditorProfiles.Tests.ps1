BeforeAll {
    . (Join-Path -Path $PSScriptRoot -ChildPath '../TestBootstrap.ps1')

    # A fake Chrome user data directory with the files Chrome keeps in each profile.
    function Write-TestChromeProfile {
        param([string]$UserData, [string]$Name, [string]$PreferencesJson)

        $directory = Join-Path -Path $UserData -ChildPath $Name
        New-Item -Path $directory -ItemType Directory -Force | Out-Null
        if ($null -ne $PreferencesJson) {
            [IO.File]::WriteAllText((Join-Path -Path $directory -ChildPath 'Preferences'), $PreferencesJson)
        }
        [IO.File]::WriteAllText((Join-Path -Path $directory -ChildPath 'Bookmarks'), "{`"roots`":{`"profile`":`"$Name`"}}")
        $directory
    }
}

Describe 'Chrome profiles' {
    BeforeEach {
        $script:UserData = Join-Path -Path $TestDrive -ChildPath "User Data $([guid]::NewGuid())"
        $script:Default = Write-TestChromeProfile -UserData $script:UserData -Name 'Default' -PreferencesJson '{"account_info":[{"email":"person@example.com"}]}'
        $script:Work = Write-TestChromeProfile -UserData $script:UserData -Name 'Profile 2' -PreferencesJson '{"google":{"services":{"username":"Work@Example.com"}}}'
        Write-TestChromeProfile -UserData $script:UserData -Name 'System Profile' -PreferencesJson '{"account_info":[{"email":"person@example.com"}]}' | Out-Null
        Write-TestChromeProfile -UserData $script:UserData -Name 'Profile 3' -PreferencesJson $null | Out-Null
        Write-TestChromeProfile -UserData $script:UserData -Name 'Profile 4' -PreferencesJson '{"account_info":[{"email":"not an address"}]}' | Out-Null
    }

    It 'reads the signed-in address from <Source>' -ForEach @(
        @{ Source = 'the account list'; Profile = 'Default'; Expected = 'person@example.com' }
        @{ Source = 'the sync user name'; Profile = 'Profile 2'; Expected = 'Work@Example.com' }
    ) {
        Get-WUChromeProfileEmail -ProfilePath (Join-Path -Path $script:UserData -ChildPath $Profile) | Should -BeExactly $Expected
    }

    It 'returns nothing for a profile without a valid address' {
        Get-WUChromeProfileEmail -ProfilePath (Join-Path -Path $script:UserData -ChildPath 'Profile 4') | Should -BeNullOrEmpty
    }

    It 'finds only user profiles signed in with the address, ignoring letter case' {
        @(Find-WUChromeProfile -Email 'work@example.com' -UserDataPath $script:UserData).FullName | Should -Be @($script:Work)
        @(Find-WUChromeProfile -Email 'person@example.com' -UserDataPath $script:UserData).FullName | Should -Be @($script:Default)
        Find-WUChromeProfile -Email 'nobody@example.com' -UserDataPath $script:UserData | Should -BeNullOrEmpty
    }

    It 'exports the <File> file and refuses to replace an existing export without Force' -ForEach @(
        @{ Command = 'Export-WUChromeBookmark'; File = 'Bookmarks' }
        @{ Command = 'Export-WUChromePreference'; File = 'Preferences' }
    ) {
        $destination = Join-Path -Path $TestDrive -ChildPath "export $([guid]::NewGuid()).json"

        & $Command -ProfilePath $script:Default -Destination $destination -WhatIf
        $destination | Should -Not -Exist

        $result = & $Command -ProfilePath $script:Default -Destination $destination
        $result.FullName | Should -Be $destination
        [IO.File]::ReadAllText($destination) | Should -BeExactly ([IO.File]::ReadAllText((Join-Path -Path $script:Default -ChildPath $File)))

        [IO.File]::WriteAllText($destination, 'older export')
        { & $Command -ProfilePath $script:Default -Destination $destination } | Should -Throw '*already exists*'
        [IO.File]::ReadAllText($destination) | Should -BeExactly 'older export'

        & $Command -ProfilePath $script:Work -Destination $destination -Force | Out-Null
        [IO.File]::ReadAllText($destination) | Should -BeExactly ([IO.File]::ReadAllText((Join-Path -Path $script:Work -ChildPath $File)))
    }
}

Describe 'Get-WUVisualStudioCodeExtension' {
    BeforeAll {
        # A fake VS Code launcher on PATH that prints extensions the way code.cmd does.
        $script:Launchers = Join-Path -Path $TestDrive -ChildPath 'launchers'
        New-Item -Path $script:Launchers -ItemType Directory | Out-Null
        foreach ($launcher in @{ Name = 'code.cmd'; Prefix = 'stable' }, @{ Name = 'code-insiders.cmd'; Prefix = 'insiders' }) {
            $script = @(
                '@echo off'
                'if "%2"=="--show-versions" ('
                "  echo $($launcher.Prefix).one@1.2.3"
                "  echo $($launcher.Prefix).two@4.5.6"
                ') else ('
                "  echo $($launcher.Prefix).one"
                "  echo $($launcher.Prefix).two"
                ')'
            ) -join "`r`n"
            [IO.File]::WriteAllText((Join-Path -Path $script:Launchers -ChildPath $launcher.Name), $script)
        }
        $script:SavedPath = $env:Path
        $env:Path = "$script:Launchers;$env:Path"
    }

    AfterAll {
        $env:Path = $script:SavedPath
    }

    It 'lists <Edition> extensions <Detail>' -ForEach @(
        @{ Edition = 'stable'; Detail = 'by name'; Parameters = @{}; Expected = @('stable.one', 'stable.two') }
        @{ Edition = 'stable'; Detail = 'with versions'; Parameters = @{ ShowVersion = $true }; Expected = @('stable.one@1.2.3', 'stable.two@4.5.6') }
        @{ Edition = 'Insiders'; Detail = 'by name'; Parameters = @{ Insiders = $true }; Expected = @('insiders.one', 'insiders.two') }
    ) {
        @(Get-WUVisualStudioCodeExtension @Parameters) | Should -Be $Expected
    }
}

Describe 'New-WUTimestampDirectory' {
    It 'creates directories named by local time that sort in creation order' {
        $parent = Join-Path -Path $TestDrive -ChildPath "timestamps $([guid]::NewGuid())"
        New-Item -Path $parent -ItemType Directory | Out-Null

        $first = New-WUTimestampDirectory -LiteralPath $parent
        $second = New-WUTimestampDirectory -LiteralPath $parent

        $first.Name | Should -Match '^\d{8}-\d{6}-\d{7}$'
        $first.Parent.FullName | Should -Be $parent
        [string]::CompareOrdinal($first.Name, $second.Name) | Should -BeLessThan 0
    }

    It 'creates nothing with WhatIf' {
        $parent = Join-Path -Path $TestDrive -ChildPath "preview $([guid]::NewGuid())"
        New-Item -Path $parent -ItemType Directory | Out-Null

        New-WUTimestampDirectory -LiteralPath $parent -WhatIf

        Get-ChildItem -LiteralPath $parent | Should -BeNullOrEmpty
    }
}

Describe 'Test-WUArchive' -Skip:(-not (Get-Command -Name '7z.exe' -ErrorAction SilentlyContinue) -and -not (Test-Path -LiteralPath (Join-Path -Path $env:ProgramFiles -ChildPath '7-Zip\7z.exe'))) {
    BeforeAll {
        $source = Join-Path -Path $TestDrive -ChildPath 'archive source'
        New-Item -Path $source -ItemType Directory | Out-Null
        [IO.File]::WriteAllText((Join-Path -Path $source -ChildPath 'data.txt'), ('content ' * 1000))
        $script:Valid = Join-Path -Path $TestDrive -ChildPath 'valid.zip'
        Compress-Archive -Path (Join-Path -Path $source -ChildPath '*') -DestinationPath $script:Valid
        $script:Broken = Join-Path -Path $TestDrive -ChildPath 'broken.zip'
        [byte[]]$bytes = [IO.File]::ReadAllBytes($script:Valid)
        # Change bytes inside the compressed data, so the archive opens but its checksum fails.
        for ($index = 60; $index -lt 80; $index++) { $bytes[$index] = $bytes[$index] -bxor 0xFF }
        [IO.File]::WriteAllBytes($script:Broken, $bytes)
    }

    It 'reports <Expected> for <Case>' -ForEach @(
        @{ Case = 'a valid archive'; File = 'Valid'; Expected = $true }
        @{ Case = 'a damaged archive'; File = 'Broken'; Expected = $false }
    ) {
        Test-WUArchive -LiteralPath (Get-Variable -Name $File -Scope Script -ValueOnly) | Should -Be $Expected
    }

    It 'refuses a directory' {
        { Test-WUArchive -LiteralPath $TestDrive } | Should -Throw '*Specify an archive file*'
    }
}
