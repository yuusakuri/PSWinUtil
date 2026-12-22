BeforeAll {
    . (Join-Path -Path $PSScriptRoot -ChildPath '../UnitTestBootstrap.ps1')
}

Describe 'Raw image writer on a disposable virtual disk' -Skip:($env:PSWINUTIL_RUN_VIRTUAL_DISK_INTEGRATION -ne '1') {
    It 'writes whole sectors and preserves bytes beyond the image' {
        $vhd = Join-Path $TestDrive 'image-writer-fixture.vhd'
        $scriptPath = Join-Path $TestDrive 'create-vhd.txt'
        [IO.File]::WriteAllLines($scriptPath, @("create vdisk file=`"$vhd`" maximum=32 type=fixed", 'exit'), [Text.Encoding]::ASCII)
        Invoke-WUNativeCommand -Command 'diskpart.exe' -ArgumentList @('/s', $scriptPath) -CaptureOutput -ErrorAction Stop | Out-Null
        $vhd | Should -Exist
        $imagePath = Join-Path $TestDrive 'fixture.img'
        Mount-DiskImage -ImagePath $vhd -Access ReadWrite -NoDriveLetter -ErrorAction Stop | Out-Null
        try {
            $disks = @(Get-DiskImage -ImagePath $vhd -ErrorAction Stop | Get-Disk -ErrorAction Stop)
            if ($disks.Count -ne 1) {
                throw 'The disposable VHD did not map to exactly one disk.'
            }
            $disk = $disks[0]
            if ($disk.BusType -notin 'File Backed Virtual', 'Virtual' -or $disk.IsBoot -or $disk.IsSystem -or
                $disk.IsOffline -or $disk.IsReadOnly -or $disk.NumberOfPartitions -ne 0 -or $disk.Size -ne 32MB) {
                throw 'The attached object is not the expected blank disposable VHD.'
            }

            $expected = [byte[]]::new(1MB + (2 * $disk.LogicalSectorSize))
            [Random]::new(42).NextBytes($expected)
            [IO.File]::WriteAllBytes($imagePath, $expected)
            [PSWinUtil.UsbDiskImage]::Write($imagePath, $disk.Number, $disk.Size, $disk.LogicalSectorSize, [string[]]@())
        } finally {
            Dismount-DiskImage -ImagePath $vhd -ErrorAction Stop | Out-Null
        }

        $stream = [IO.File]::OpenRead($vhd)
        $reader = [IO.BinaryReader]::new($stream)
        try {
            $actual = $reader.ReadBytes($expected.Length)
            [Collections.StructuralComparisons]::StructuralEqualityComparer.Equals($expected, $actual) | Should -BeTrue
            $reader.ReadByte() | Should -Be 0
        } finally {
            $reader.Dispose()
        }
    }
}
