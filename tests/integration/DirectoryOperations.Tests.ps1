BeforeAll {
    . (Join-Path -Path $PSScriptRoot -ChildPath '../TestBootstrap.ps1')

    function Write-TestTree {
        param([string]$Path)

        New-Item -Path (Join-Path -Path $Path -ChildPath 'nested/deeper') -ItemType Directory -Force | Out-Null
        [IO.File]::WriteAllText((Join-Path -Path $Path -ChildPath 'top.txt'), 'top')
        [IO.File]::WriteAllText((Join-Path -Path $Path -ChildPath 'nested/deeper/leaf.txt'), 'leaf')
        $hidden = Join-Path -Path $Path -ChildPath 'hidden.txt'
        [IO.File]::WriteAllText($hidden, 'hidden')
        [IO.File]::SetAttributes($hidden, [IO.FileAttributes]::Hidden)
        $readOnly = Join-Path -Path $Path -ChildPath 'nested/read-only.txt'
        [IO.File]::WriteAllText($readOnly, 'read-only')
        [IO.File]::SetAttributes($readOnly, [IO.FileAttributes]::ReadOnly)
    }
}

Describe 'Clear-WUDirectory' {
    BeforeEach {
        $script:Target = Join-Path -Path $TestDrive -ChildPath "clear target $([guid]::NewGuid())"
        Write-TestTree -Path $script:Target
    }

    It 'removes every entry, including hidden and read-only files, and keeps the directory' {
        Clear-WUDirectory -LiteralPath $script:Target -Confirm:$false

        $script:Target | Should -Exist
        Get-ChildItem -LiteralPath $script:Target -Force | Should -BeNullOrEmpty
    }

    It 'removes a directory link inside the directory without touching the linked directory' {
        $outside = Join-Path -Path $TestDrive -ChildPath "outside $([guid]::NewGuid())"
        Write-TestTree -Path $outside
        New-Item -Path (Join-Path -Path $script:Target -ChildPath 'link') -ItemType Junction -Value $outside | Out-Null

        Clear-WUDirectory -LiteralPath $script:Target -Confirm:$false

        Get-ChildItem -LiteralPath $script:Target -Force | Should -BeNullOrEmpty
        Join-Path -Path $outside -ChildPath 'nested/deeper/leaf.txt' | Should -Exist
    }

    It 'removes nothing with WhatIf' {
        $before = @(Get-ChildItem -LiteralPath $script:Target -Recurse -Force).Count

        Clear-WUDirectory -LiteralPath $script:Target -WhatIf

        @(Get-ChildItem -LiteralPath $script:Target -Recurse -Force).Count | Should -Be $before
    }

    It 'refuses a <Kind> before removing anything' -ForEach @(
        @{ Kind = 'volume root' }
        @{ Kind = 'directory link' }
        @{ Kind = 'file' }
    ) {
        $path = switch ($Kind) {
            'volume root' { [IO.Path]::GetPathRoot($TestDrive) }
            'directory link' {
                $link = Join-Path -Path $TestDrive -ChildPath "link $([guid]::NewGuid())"
                New-Item -Path $link -ItemType Junction -Value $script:Target | Out-Null
                $link
            }
            'file' { Join-Path -Path $script:Target -ChildPath 'top.txt' }
        }

        # WhatIf keeps the test harmless even if the check were missing.
        { Clear-WUDirectory -LiteralPath $path -WhatIf } | Should -Throw '*neither a volume root nor a directory link*'
        Join-Path -Path $script:Target -ChildPath 'top.txt' | Should -Exist
    }
}

Describe 'Merge-WUDirectory' {
    BeforeEach {
        $script:Source = Join-Path -Path $TestDrive -ChildPath "merge source $([guid]::NewGuid())"
        $script:Destination = Join-Path -Path $TestDrive -ChildPath "merge destination $([guid]::NewGuid())"
        New-Item -Path (Join-Path -Path $script:Source -ChildPath 'nested') -ItemType Directory -Force | Out-Null
        [IO.File]::WriteAllText((Join-Path -Path $script:Source -ChildPath 'new.txt'), 'new')
        [IO.File]::WriteAllText((Join-Path -Path $script:Source -ChildPath 'nested/shared.txt'), 'from source')
        New-Item -Path (Join-Path -Path $script:Destination -ChildPath 'nested') -ItemType Directory -Force | Out-Null
        $shared = Join-Path -Path $script:Destination -ChildPath 'nested/shared.txt'
        [IO.File]::WriteAllText($shared, 'kept in destination')
        # The destination copy is newer, so only Overwrite may replace it.
        [IO.File]::SetLastWriteTimeUtc($shared, [DateTime]::UtcNow.AddDays(1))
        [IO.File]::WriteAllText((Join-Path -Path $script:Destination -ChildPath 'only-destination.txt'), 'only destination')
    }

    It 'adds missing files and keeps existing destination files without Overwrite' {
        Merge-WUDirectory -Source $script:Source -Destination $script:Destination

        [IO.File]::ReadAllText((Join-Path -Path $script:Destination -ChildPath 'new.txt')) | Should -BeExactly 'new'
        [IO.File]::ReadAllText((Join-Path -Path $script:Destination -ChildPath 'nested/shared.txt')) | Should -BeExactly 'kept in destination'
        Join-Path -Path $script:Destination -ChildPath 'only-destination.txt' | Should -Exist
    }

    It 'replaces existing destination files with Overwrite and keeps files only in the destination' {
        Merge-WUDirectory -Source $script:Source -Destination $script:Destination -Overwrite

        [IO.File]::ReadAllText((Join-Path -Path $script:Destination -ChildPath 'nested/shared.txt')) | Should -BeExactly 'from source'
        Join-Path -Path $script:Destination -ChildPath 'only-destination.txt' | Should -Exist
    }

    It 'accepts a sibling destination whose name starts with the source name' {
        $sibling = $script:Source + 'b'

        Merge-WUDirectory -Source $script:Source -Destination $sibling

        Join-Path -Path $sibling -ChildPath 'nested/shared.txt' | Should -Exist
    }

    It 'refuses a destination that is <Case>' -ForEach @(
        @{ Case = 'the source'; Relative = '' }
        @{ Case = 'inside the source'; Relative = 'nested\copy' }
    ) {
        $destination = if ($Relative) { Join-Path -Path $script:Source -ChildPath $Relative } else { $script:Source + '\' }

        { Merge-WUDirectory -Source $script:Source -Destination $destination } | Should -Throw '*outside the source*'
        Join-Path -Path $script:Source -ChildPath 'nested/copy' | Should -Not -Exist
    }

    It 'reports a robocopy failure' {
        $file = Join-Path -Path $TestDrive -ChildPath "file destination $([guid]::NewGuid()).txt"
        [IO.File]::WriteAllText($file, 'file')

        { Merge-WUDirectory -Source $script:Source -Destination $file } | Should -Throw
    }

    It 'copies nothing with WhatIf' {
        $destination = Join-Path -Path $TestDrive -ChildPath "preview $([guid]::NewGuid())"

        Merge-WUDirectory -Source $script:Source -Destination $destination -WhatIf

        $destination | Should -Not -Exist
    }
}

Describe 'Batch command arguments' {
    BeforeAll {
        $script:BatchDirectory = Join-Path -Path $TestDrive -ChildPath 'batch tools (x86) & more'
        New-Item -Path $script:BatchDirectory -ItemType Directory | Out-Null
        $script:BatchPath = Join-Path -Path $script:BatchDirectory -ChildPath 'echo args.cmd'
        # The batch file writes each argument it receives on its own line, keeping any quotes cmd.exe passed.
        $batch = @(
            '@echo off'
            ':next'
            'if [%1]==[] goto :eof'
            '>>"%PSWINUTIL_ARGUMENT_LOG%" echo(%1'
            'shift'
            'goto next'
        ) -join "`r`n"
        [IO.File]::WriteAllText($script:BatchPath, $batch)

        function Invoke-TestBatch {
            param([string[]]$ArgumentList)

            $log = Join-Path -Path $TestDrive -ChildPath "arguments $([guid]::NewGuid()).txt"
            $startInfo = [Diagnostics.ProcessStartInfo]::new('cmd.exe', (New-WUCmdArgument -CommandPath $script:BatchPath -ArgumentList $ArgumentList))
            $startInfo.UseShellExecute = $false
            $startInfo.EnvironmentVariables['PSWINUTIL_ARGUMENT_LOG'] = $log
            $process = [Diagnostics.Process]::Start($startInfo)
            $process.WaitForExit()
            $process.ExitCode | Should -Be 0
            # cmd.exe removes surrounding quotes when a batch file reads %~1; the log keeps %1, so remove them here.
            if (Test-Path -LiteralPath $log) {
                [IO.File]::ReadAllLines($log) | ForEach-Object { $_ -replace '^"(.*)"$', '$1' }
            }
        }
    }

    It 'delivers <Value> to a batch file unchanged' -ForEach @(
        @{ Value = 'plain' }
        @{ Value = 'two words' }
        @{ Value = 'a&b' }
        @{ Value = 'a<b' }
        @{ Value = 'a>b' }
        @{ Value = 'a|b' }
        @{ Value = 'a^b' }
        @{ Value = '(group)' }
        @{ Value = 'C:\Program Files\tool.exe' }
    ) {
        @(Invoke-TestBatch -ArgumentList @('first', $Value, 'last')) | Should -Be @('first', $Value, 'last')
    }

    It 'keeps an empty argument as its own argument' {
        @(Invoke-TestBatch -ArgumentList @('first', '', 'last')) | Should -Be @('first', '', 'last')
    }

    It 'refuses <Name>, which cmd.exe would expand or misread' -ForEach @(
        @{ Name = 'a double quote'; Value = 'say "hi"' }
        @{ Name = 'a percent sign'; Value = '%PATH%' }
        @{ Name = 'an exclamation mark'; Value = 'hello!' }
        @{ Name = 'a control character'; Value = "tab`there" }
        @{ Name = 'a trailing backslash'; Value = 'C:\folder\' }
    ) {
        { New-WUCmdArgument -CommandPath $script:BatchPath -ArgumentList $Value } | Should -Throw '*cannot contain*'
        { ConvertTo-WUCmdArgument -Argument $Value } | Should -Throw '*cannot contain*'
    }

    It 'refuses a command path that cmd.exe would expand' {
        { New-WUCmdArgument -CommandPath 'C:\%USERNAME%\tool.cmd' } | Should -Throw '*path is invalid*'
    }
}
