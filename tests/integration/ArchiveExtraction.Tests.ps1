BeforeAll {
    . (Join-Path -Path $PSScriptRoot -ChildPath '../TestBootstrap.ps1')
}

Describe 'Archive extraction with tar' {
    It 'extracts a complete tar archive and supports selecting a single entry' {
        $fixture = New-Item -Path (Join-Path $TestDrive 'source files') -ItemType Directory
        [IO.File]::WriteAllText((Join-Path $fixture.FullName 'one.txt'), 'first')
        [IO.File]::WriteAllText((Join-Path $fixture.FullName 'two.txt'), 'second')
        $archive = Join-Path $TestDrive 'test archive.tar'
        Invoke-WUNativeCommand -Command 'tar.exe' -ArgumentList @(
            '-cf', $archive, '-C', $fixture.FullName, 'one.txt', 'two.txt'
        ) -CaptureOutput -ErrorAction Stop | Out-Null

        $full = Expand-WUArchive -LiteralPath $archive
        [IO.File]::ReadAllText((Join-Path $full.FullName 'one.txt')) | Should -BeExactly 'first'
        [IO.File]::ReadAllText((Join-Path $full.FullName 'two.txt')) | Should -BeExactly 'second'

        $selected = Expand-WUArchive -LiteralPath $archive -EntryPath 'two.txt' -Destination (Join-Path $TestDrive 'selected files')
        @(Get-ChildItem -LiteralPath $selected.FullName -Name) | Should -Be @('two.txt')

        $preview = Join-Path $TestDrive 'preview files'
        Expand-WUArchive -LiteralPath $archive -Destination $preview -WhatIf
        $preview | Should -Not -Exist
    }
}
