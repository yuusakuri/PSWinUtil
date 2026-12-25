BeforeAll {
    . (Join-Path -Path $PSScriptRoot -ChildPath '../TestBootstrap.ps1')
}

Describe 'Archive and directory commands' {
    It 'does not treat a locked archive as confirmed corruption' {
        $file = New-Item -Path (Join-Path -Path $TestDrive -ChildPath 'locked.zip') -ItemType File
        Mock Get-WUSevenZipCommand -ModuleName PSWinUtil { '7z.exe' }
        Mock Invoke-WUNativeCommand -ModuleName PSWinUtil {
            [PSWinUtil.NativeCommandResult]::new($true, 2, '', 'Access is denied')
        }
        { Remove-WUBrokenArchive -LiteralPath $file.FullName -Confirm:$false } | Should -Throw
        Test-Path -LiteralPath $file.FullName | Should -BeTrue
    }

    It 'keeps archives whose paths contain diagnostic text' {
        $archive = New-Item -Path (Join-Path $TestDrive 'CRC Failed.zip') -ItemType File
        Mock Get-WUSevenZipCommand -ModuleName PSWinUtil { '7z.exe' }
        Mock Invoke-WUNativeCommand -ModuleName PSWinUtil {
            [PSWinUtil.NativeCommandResult]::new($true, 2, 'Testing archive: C:\CRC Failed.zip', 'ERROR: Unsupported Method : sample.txt')
        }

        { Remove-WUBrokenArchive -LiteralPath $archive.FullName -Confirm:$false } | Should -Throw
        $archive.FullName | Should -Exist
    }

    It 'recognizes an explicit CRC failure when testing an archive' {
        $archive = New-Item -Path (Join-Path $TestDrive 'broken.zip') -ItemType File
        Mock Get-WUSevenZipCommand -ModuleName PSWinUtil { '7z.exe' }
        Mock Invoke-WUNativeCommand -ModuleName PSWinUtil {
            [PSWinUtil.NativeCommandResult]::new($true, 2, '', 'ERROR: CRC Failed : sample.txt')
        }

        Remove-WUBrokenArchive -LiteralPath $archive.FullName -WhatIf
        $archive.FullName | Should -Exist

        Remove-WUBrokenArchive -LiteralPath $archive.FullName -Confirm:$false
        $archive.FullName | Should -Not -Exist
    }

    It 'imports quoted values without consuming quotes in comments' {
        $file = Join-Path $TestDrive '.env'
        $name = 'PSWINUTIL_DOTENV_TEST_' + [guid]::NewGuid().ToString('N')
        [IO.File]::WriteAllText($file, $name + '="production" # "development" is disabled')

        try {
            Import-WUDotEnv -LiteralPath $file -WhatIf
            [Environment]::GetEnvironmentVariable($name, 'Process') | Should -BeNullOrEmpty

            Import-WUDotEnv -LiteralPath $file
            [Environment]::GetEnvironmentVariable($name, 'Process') | Should -BeExactly 'production'
        } finally {
            [Environment]::SetEnvironmentVariable($name, $null, 'Process')
        }
    }

    It 'passes the archive, destination, and selected entries to tar' {
        $archive = Join-Path $TestDrive 'test archive.tar'
        [void](New-Item -Path $archive -ItemType File)
        $destination = Join-Path $TestDrive 'selected files'
        Mock Invoke-WUNativeCommand -ModuleName PSWinUtil {}

        $selected = Expand-WUArchive -LiteralPath $archive -EntryPath 'two.txt' -Destination $destination

        $selected.FullName | Should -Be $destination
        Should -Invoke Invoke-WUNativeCommand -ModuleName PSWinUtil -Times 1 -Exactly -ParameterFilter {
            $Command -eq 'tar.exe' -and ($ArgumentList -join '|') -eq "-xf|$archive|-C|$destination|--|two.txt"
        }
    }

    It 'requires Recurse to use an archive directory input' {
        { Expand-WUArchive -LiteralPath $TestDrive } | Should -Throw
    }

    It 'returns content differences for files with the same name and length' {
        $left = New-Item -Path (Join-Path $TestDrive 'left') -ItemType Directory
        $right = New-Item -Path (Join-Path $TestDrive 'right') -ItemType Directory
        [IO.File]::WriteAllText((Join-Path $left.FullName 'data.txt'), 'one')
        [IO.File]::WriteAllText((Join-Path $right.FullName 'data.txt'), 'two')
        $result = Compare-WUDirectory -Source $left.FullName -Destination $right.FullName
        $result.RelativePath | Should -Be 'data.txt'
        $result.Status | Should -Be 'Changed'
    }

    It 'mirrors archive folders when the source directory ends with a separator' {
        $source = New-Item -Path (Join-Path $TestDrive 'trailing source') -ItemType Directory
        $nested = New-Item -Path (Join-Path $source.FullName 'nested') -ItemType Directory
        [void](New-Item -Path (Join-Path $source.FullName 'top.tar') -ItemType File)
        [void](New-Item -Path (Join-Path $nested.FullName 'inner.tar') -ItemType File)
        $destination = Join-Path $TestDrive 'trailing destination'
        Mock Invoke-WUNativeCommand -ModuleName PSWinUtil {}

        $extracted = @(Expand-WUArchive -LiteralPath ($source.FullName + '\') -Recurse -Destination $destination)

        @($extracted.FullName | Sort-Object) | Should -Be @(
            (Join-Path $destination 'nested\inner')
            (Join-Path $destination 'top')
        )
    }
}
