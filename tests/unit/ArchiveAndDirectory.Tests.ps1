BeforeAll {
    Import-Module (Join-Path -Path $PSScriptRoot -ChildPath '../../output/PSWinUtil/PSWinUtil.psd1') -Force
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
}
