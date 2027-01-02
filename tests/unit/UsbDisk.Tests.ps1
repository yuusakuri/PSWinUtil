BeforeAll {
    . (Join-Path -Path $PSScriptRoot -ChildPath '../TestBootstrap.ps1')

    $script:UsbDiskNumber = 9
    $script:InternalDiskNumber = 8

    function Write-TestFile {
        param(
            [Parameter(Mandatory = $true)]
            [string]$Path,

            [string]$Content = 'content'
        )

        $directory = Split-Path -Path $Path -Parent
        [System.IO.Directory]::CreateDirectory($directory) | Out-Null
        [System.IO.File]::WriteAllText($Path, $Content, [System.Text.UTF8Encoding]::new($false))
    }

    function Write-TestSparseFile {
        param(
            [Parameter(Mandatory = $true)]
            [string]$Path,

            [Parameter(Mandatory = $true)]
            [long]$Length
        )

        # A sparse file reports its full length without using that much disk space.
        $directory = Split-Path -Path $Path -Parent
        [System.IO.Directory]::CreateDirectory($directory) | Out-Null
        [System.IO.File]::Create($Path).Dispose()
        & fsutil.exe sparse setflag $Path | Out-Null
        if ($LASTEXITCODE -ne 0) {
            throw "fsutil could not mark the test file as sparse: $Path"
        }
        $stream = [System.IO.File]::Open($Path, [System.IO.FileMode]::Open, [System.IO.FileAccess]::ReadWrite)
        try {
            $stream.SetLength($Length)
        } finally {
            $stream.Dispose()
        }
    }

    function Add-TestDriveMapping {
        param(
            [Parameter(Mandatory = $true)]
            [string]$Path
        )

        # subst maps a free drive letter to a folder, so the test writes to a drive root as the command does.
        $letter = [char[]](90..68) | ForEach-Object { [string]$_ } |
            Where-Object { -not (Test-Path -LiteralPath "${_}:\") } |
            Select-Object -First 1
        [System.IO.Directory]::CreateDirectory($Path) | Out-Null
        & subst.exe "${letter}:" $Path
        if ($LASTEXITCODE -ne 0) {
            throw "subst could not map drive $letter to the test folder."
        }
        $letter
    }

    function Dismount-TestDriveMapping {
        param(
            [string]$Letter
        )

        if ($Letter) {
            & subst.exe "${Letter}:" /d | Out-Null
        }
    }
}

Describe 'Repair-WUUsbDisk' {
    BeforeEach {
        Mock -CommandName Get-Disk -ModuleName PSWinUtil -MockWith {
            $disks = @(
                [pscustomobject]@{
                    Number = 8
                    FriendlyName = 'Internal Disk'
                    BusType = 'SATA'
                    IsOffline = $true
                    IsReadOnly = $true
                }
                [pscustomobject]@{
                    Number = 9
                    FriendlyName = 'Test Flash Drive'
                    BusType = 'USB'
                    IsOffline = $true
                    IsReadOnly = $true
                }
            )
            if ($PesterBoundParameters.ContainsKey('Number')) {
                return $disks | Where-Object { $_.Number -in $Number }
            }

            $disks
        }
        Mock -CommandName Set-Disk -ModuleName PSWinUtil -MockWith { }
        Mock -CommandName Get-Partition -ModuleName PSWinUtil -MockWith {
            [pscustomobject]@{
                DiskNumber = 9
                PartitionNumber = 1
                DriveLetter = [char]0
                IsOffline = $true
                IsHidden = $false
                Type = 'FAT32'
            }
            [pscustomobject]@{
                DiskNumber = 9
                PartitionNumber = 2
                DriveLetter = [char]0
                IsOffline = $false
                IsHidden = $true
                Type = 'Reserved'
            }
            [pscustomobject]@{
                DiskNumber = 8
                PartitionNumber = 1
                DriveLetter = [char]0
                IsOffline = $true
                IsHidden = $false
                Type = 'IFS'
            }
        }
        Mock -CommandName Set-Partition -ModuleName PSWinUtil -MockWith { }
        Mock -CommandName Add-PartitionAccessPath -ModuleName PSWinUtil -MockWith { }
    }

    It 'brings an offline read-only USB disk online and makes it writable' {
        Repair-WUUsbDisk -DiskNumber $script:UsbDiskNumber

        Should -Invoke -CommandName Set-Disk -ModuleName PSWinUtil -Times 1 -Exactly -ParameterFilter {
            $Number -eq 9 -and $PesterBoundParameters.ContainsKey('IsOffline') -and -not $IsOffline
        }
        Should -Invoke -CommandName Set-Disk -ModuleName PSWinUtil -Times 1 -Exactly -ParameterFilter {
            $Number -eq 9 -and $PesterBoundParameters.ContainsKey('IsReadOnly') -and -not $IsReadOnly
        }
    }

    It 'brings an offline partition online and assigns a drive letter only to the data partition' {
        Repair-WUUsbDisk -DiskNumber $script:UsbDiskNumber

        Should -Invoke -CommandName Set-Partition -ModuleName PSWinUtil -Times 1 -Exactly -ParameterFilter {
            $DiskNumber -eq 9 -and $PartitionNumber -eq 1 -and -not $IsOffline
        }
        Should -Invoke -CommandName Add-PartitionAccessPath -ModuleName PSWinUtil -Times 1 -Exactly
        Should -Invoke -CommandName Add-PartitionAccessPath -ModuleName PSWinUtil -Times 1 -Exactly -ParameterFilter {
            $DiskNumber -eq 9 -and $PartitionNumber -eq 1 -and $AssignDriveLetter
        }
    }

    It 'repairs only USB disks when no disk number is specified' {
        Repair-WUUsbDisk

        Should -Invoke -CommandName Set-Disk -ModuleName PSWinUtil -Times 2 -Exactly
        Should -Invoke -CommandName Set-Disk -ModuleName PSWinUtil -Times 0 -Exactly -ParameterFilter {
            $Number -eq 8
        }
    }

    It 'accepts disks from the pipeline by their number' {
        [pscustomobject]@{ Number = $script:UsbDiskNumber } | Repair-WUUsbDisk

        Should -Invoke -CommandName Set-Disk -ModuleName PSWinUtil -Times 2 -Exactly
    }

    It 'rejects a disk that is not connected through USB' {
        { Repair-WUUsbDisk -DiskNumber $script:InternalDiskNumber -ErrorAction Stop } |
            Should -Throw '*not a USB disk*'

        Should -Invoke -CommandName Set-Disk -ModuleName PSWinUtil -Times 0 -Exactly
        Should -Invoke -CommandName Set-Partition -ModuleName PSWinUtil -Times 0 -Exactly
    }

    It 'changes nothing when previewing the repair' {
        Repair-WUUsbDisk -DiskNumber $script:UsbDiskNumber -WhatIf

        Should -Invoke -CommandName Set-Disk -ModuleName PSWinUtil -Times 0 -Exactly
        Should -Invoke -CommandName Set-Partition -ModuleName PSWinUtil -Times 0 -Exactly
        Should -Invoke -CommandName Add-PartitionAccessPath -ModuleName PSWinUtil -Times 0 -Exactly
    }
}

Describe 'Format-WUUsbDisk' {
    BeforeEach {
        # A fake disk that the storage commands partition and format.
        $script:DiskPartitionStyle = 'MBR'
        $script:DiskSize = 16GB
        $script:DiskReadOnly = $false
        $script:AssignedDriveLetter = [char]'E'
        Mock -CommandName Get-Disk -ModuleName PSWinUtil -MockWith {
            $busType = 'USB'
            if ($Number -eq 8) {
                $busType = 'SATA'
            }

            [pscustomobject]@{
                Number = $Number | Select-Object -First 1
                FriendlyName = 'Test Disk'
                BusType = $busType
                PartitionStyle = $script:DiskPartitionStyle
                Size = $script:DiskSize
                IsOffline = $false
                IsReadOnly = $script:DiskReadOnly
            }
        }
        Mock -CommandName Set-Disk -ModuleName PSWinUtil -MockWith { }
        Mock -CommandName Clear-Disk -ModuleName PSWinUtil -MockWith { }
        Mock -CommandName Initialize-Disk -ModuleName PSWinUtil -MockWith { }
        Mock -CommandName New-Partition -ModuleName PSWinUtil -MockWith {
            $letter = $script:AssignedDriveLetter
            if ($PesterBoundParameters.ContainsKey('DriveLetter')) {
                $letter = $DriveLetter
            }
            [pscustomobject]@{ DriveLetter = $letter }
        }
        Mock -CommandName Format-Volume -ModuleName PSWinUtil -MockWith { }
        Mock -CommandName Get-Volume -ModuleName PSWinUtil -MockWith {
            [pscustomobject]@{ DriveLetter = $DriveLetter }
        }
    }

    It 'formats the disk as FAT32 on MBR by default' {
        Format-WUUsbDisk -DiskNumber $script:UsbDiskNumber -Confirm:$false

        Should -Invoke -CommandName Format-Volume -ModuleName PSWinUtil -Times 1 -Exactly -ParameterFilter {
            "$DriveLetter" -eq 'E' -and $FileSystem -eq 'FAT32' -and
            -not $PesterBoundParameters.ContainsKey('NewFileSystemLabel')
        }
        Should -Invoke -CommandName New-Partition -ModuleName PSWinUtil -Times 1 -Exactly -ParameterFilter {
            $DiskNumber -eq 9 -and "$MbrType" -eq 'FAT32' -and $AssignDriveLetter
        }
    }

    It 'erases a partitioned disk and limits a FAT32 partition to 32000 MB' {
        $script:DiskSize = 64GB
        $script:DiskReadOnly = $true

        Format-WUUsbDisk -DiskNumber $script:UsbDiskNumber -Confirm:$false

        Should -Invoke -CommandName Set-Disk -ModuleName PSWinUtil -Times 1 -Exactly -ParameterFilter {
            $PesterBoundParameters.ContainsKey('IsReadOnly') -and -not $IsReadOnly
        }
        Should -Invoke -CommandName Clear-Disk -ModuleName PSWinUtil -Times 1 -Exactly -ParameterFilter {
            $Number -eq 9 -and $RemoveData -and $RemoveOEM
        }
        Should -Invoke -CommandName Initialize-Disk -ModuleName PSWinUtil -Times 0 -Exactly
        Should -Invoke -CommandName New-Partition -ModuleName PSWinUtil -Times 1 -Exactly -ParameterFilter {
            $Size -eq 32000MB -and -not $UseMaximumSize
        }
    }

    It 'initializes an empty disk with the requested style, drive letter, and label' {
        $script:DiskPartitionStyle = 'RAW'
        $formatParameters = @{
            DiskNumber = $script:UsbDiskNumber
            FileSystem = 'NTFS'
            PartitionStyle = 'GPT'
            DriveLetter = 'u'
            FileSystemLabel = 'DATA'
            Confirm = $false
        }

        Format-WUUsbDisk @formatParameters

        Should -Invoke -CommandName Clear-Disk -ModuleName PSWinUtil -Times 0 -Exactly
        Should -Invoke -CommandName Initialize-Disk -ModuleName PSWinUtil -Times 1 -Exactly -ParameterFilter {
            $Number -eq 9 -and "$PartitionStyle" -eq 'GPT'
        }
        Should -Invoke -CommandName New-Partition -ModuleName PSWinUtil -Times 1 -Exactly -ParameterFilter {
            $UseMaximumSize -and "$DriveLetter" -eq 'U' -and
            -not $PesterBoundParameters.ContainsKey('MbrType') -and -not $AssignDriveLetter
        }
        Should -Invoke -CommandName Format-Volume -ModuleName PSWinUtil -Times 1 -Exactly -ParameterFilter {
            "$DriveLetter" -eq 'U' -and $FileSystem -eq 'NTFS' -and $NewFileSystemLabel -eq 'DATA'
        }
    }

    It 'fails without formatting when Windows assigns no drive letter' {
        $script:AssignedDriveLetter = [char]0

        { Format-WUUsbDisk -DiskNumber $script:UsbDiskNumber -FileSystem 'exFAT' -Confirm:$false } |
            Should -Throw '*did not assign a drive letter*'

        Should -Invoke -CommandName Format-Volume -ModuleName PSWinUtil -Times 0 -Exactly
    }

    It 'returns the formatted volume only when requested' {
        Format-WUUsbDisk -DiskNumber $script:UsbDiskNumber -Confirm:$false | Should -BeNullOrEmpty

        $volume = Format-WUUsbDisk -DiskNumber $script:UsbDiskNumber -PassThru -Confirm:$false
        $volume.DriveLetter | Should -Be 'E'
    }

    It 'rejects a disk that is not connected through USB' {
        { Format-WUUsbDisk -DiskNumber $script:InternalDiskNumber -Confirm:$false } |
            Should -Throw '*not a USB disk*'

        Should -Invoke -CommandName Clear-Disk -ModuleName PSWinUtil -Times 0 -Exactly
        Should -Invoke -CommandName Format-Volume -ModuleName PSWinUtil -Times 0 -Exactly
    }

    It 'formats the only connected USB disk when no disk number is specified' {
        Mock -CommandName Get-Disk -ModuleName PSWinUtil -ParameterFilter { -not $PesterBoundParameters.ContainsKey('Number') } -MockWith {
            [pscustomobject]@{ Number = 8; FriendlyName = 'Internal Disk'; BusType = 'SATA' }
            [pscustomobject]@{ Number = 9; FriendlyName = 'Test Flash Drive'; BusType = 'USB' }
        }

        Format-WUUsbDisk -Confirm:$false

        Should -Invoke -CommandName Clear-Disk -ModuleName PSWinUtil -Times 1 -Exactly -ParameterFilter { $Number -eq 9 }
    }

    It 'formats nothing when no disk number is specified and several USB disks are connected' {
        Mock -CommandName Get-Disk -ModuleName PSWinUtil -ParameterFilter { -not $PesterBoundParameters.ContainsKey('Number') } -MockWith {
            [pscustomobject]@{ Number = 7; FriendlyName = 'Backup Drive'; BusType = 'USB' }
            [pscustomobject]@{ Number = 9; FriendlyName = 'Test Flash Drive'; BusType = 'USB' }
        }

        { Format-WUUsbDisk -Confirm:$false } | Should -Throw '*More than one USB disk*7, 9*'

        Should -Invoke -CommandName Clear-Disk -ModuleName PSWinUtil -Times 0 -Exactly
        Should -Invoke -CommandName Format-Volume -ModuleName PSWinUtil -Times 0 -Exactly
    }

    It 'fails when no disk number is specified and no USB disk is connected' {
        Mock -CommandName Get-Disk -ModuleName PSWinUtil -ParameterFilter { -not $PesterBoundParameters.ContainsKey('Number') } -MockWith {
            [pscustomobject]@{ Number = 8; FriendlyName = 'Internal Disk'; BusType = 'SATA' }
        }

        { Format-WUUsbDisk -Confirm:$false } | Should -Throw '*No USB disk is connected*'

        Should -Invoke -CommandName Format-Volume -ModuleName PSWinUtil -Times 0 -Exactly
    }

    It 'rejects the disk that contains the running Windows installation' {
        Mock -CommandName Get-Disk -ModuleName PSWinUtil -MockWith {
            [pscustomobject]@{
                Number = $Number | Select-Object -First 1
                FriendlyName = 'Windows To Go'
                BusType = 'USB'
                IsBoot = $true
            }
        }

        { Format-WUUsbDisk -DiskNumber $script:UsbDiskNumber -Confirm:$false } |
            Should -Throw '*running Windows installation*'

        Should -Invoke -CommandName Clear-Disk -ModuleName PSWinUtil -Times 0 -Exactly
        Should -Invoke -CommandName Format-Volume -ModuleName PSWinUtil -Times 0 -Exactly
    }

    It 'erases nothing when previewing the format' {
        Format-WUUsbDisk -DiskNumber $script:UsbDiskNumber -WhatIf

        Should -Invoke -CommandName Clear-Disk -ModuleName PSWinUtil -Times 0 -Exactly
        Should -Invoke -CommandName Format-Volume -ModuleName PSWinUtil -Times 0 -Exactly
    }
}

Describe 'New-WUBootableUsbDisk' {
    BeforeEach {
        $testRoot = Join-Path -Path $TestDrive -ChildPath ([guid]::NewGuid().ToString('N'))
        $script:ImagePath = Join-Path -Path $testRoot -ChildPath 'image.iso'
        Write-TestFile -Path $script:ImagePath
        $script:IsoDriveLetter = Add-TestDriveMapping -Path (Join-Path -Path $testRoot -ChildPath 'iso')
        $script:UsbDriveLetter = Add-TestDriveMapping -Path (Join-Path -Path $testRoot -ChildPath 'usb')
        $script:IsoRoot = "$($script:IsoDriveLetter):\"
        $script:UsbRoot = "$($script:UsbDriveLetter):\"
        $script:DiskSize = 16GB
        Write-TestFile -Path (Join-Path -Path $script:IsoRoot -ChildPath 'EFI\BOOT\bootx64.efi') -Content 'boot'
        New-Item -Path (Join-Path -Path $script:IsoRoot -ChildPath 'empty') -ItemType Directory | Out-Null

        # A fake USB disk that the storage commands partition and format, and a fake mount of the ISO image.
        Mock -CommandName Get-Disk -ModuleName PSWinUtil -MockWith {
            [pscustomobject]@{
                Number = $Number | Select-Object -First 1
                FriendlyName = 'Test Flash Drive'
                BusType = 'USB'
                PartitionStyle = 'GPT'
                Size = $script:DiskSize
                IsOffline = $false
                IsReadOnly = $false
            }
        }
        Mock -CommandName Set-Disk -ModuleName PSWinUtil -MockWith { }
        Mock -CommandName Clear-Disk -ModuleName PSWinUtil -MockWith { }
        Mock -CommandName Initialize-Disk -ModuleName PSWinUtil -MockWith { }
        Mock -CommandName New-Partition -ModuleName PSWinUtil -MockWith {
            [pscustomobject]@{ DriveLetter = [char]$script:UsbDriveLetter }
        }
        Mock -CommandName Format-Volume -ModuleName PSWinUtil -MockWith { }
        Mock -CommandName Get-Volume -ModuleName PSWinUtil -MockWith {
            [pscustomobject]@{ DriveLetter = $DriveLetter }
        }
        Mock -CommandName Mount-DiskImage -ModuleName PSWinUtil -MockWith { }
        Mock -CommandName Dismount-DiskImage -ModuleName PSWinUtil -MockWith { }
        Mock -CommandName Get-WUIsoVolume -ModuleName PSWinUtil -MockWith {
            [pscustomobject]@{
                Root = $script:IsoRoot
                FileSystemLabel = 'Ubuntu-Server 24.04 LTS amd64'
            }
        }
        # Splitting needs a real Windows image, so the split writes a placeholder part instead.
        Mock -CommandName Split-WindowsImage -ModuleName PSWinUtil -MockWith {
            [System.IO.File]::WriteAllText($SplitImagePath, 'part')
        }
    }

    AfterEach {
        Dismount-TestDriveMapping -Letter $script:IsoDriveLetter
        Dismount-TestDriveMapping -Letter $script:UsbDriveLetter
    }

    It 'formats the disk as FAT32 on MBR with the ISO label and copies the ISO content' {
        New-WUBootableUsbDisk -ImagePath $script:ImagePath -DiskNumber $script:UsbDiskNumber -Confirm:$false

        Should -Invoke -CommandName Clear-Disk -ModuleName PSWinUtil -Times 1 -Exactly -ParameterFilter { $Number -eq 9 }
        Should -Invoke -CommandName Set-Disk -ModuleName PSWinUtil -Times 1 -Exactly -ParameterFilter { $PartitionStyle -eq 'MBR' }
        Should -Invoke -CommandName New-Partition -ModuleName PSWinUtil -Times 1 -Exactly -ParameterFilter { "$MbrType" -eq 'FAT32' }
        Should -Invoke -CommandName Format-Volume -ModuleName PSWinUtil -Times 1 -Exactly -ParameterFilter {
            $FileSystem -eq 'FAT32' -and $NewFileSystemLabel -ceq 'UBUNTU-SERV'
        }
        [System.IO.File]::ReadAllText((Join-Path -Path $script:UsbRoot -ChildPath 'EFI\BOOT\bootx64.efi')) | Should -BeExactly 'boot'
        Join-Path -Path $script:UsbRoot -ChildPath 'empty' | Should -Exist
        Should -Invoke -CommandName Dismount-DiskImage -ModuleName PSWinUtil -Times 1 -Exactly -ParameterFilter {
            $ImagePath -eq $script:ImagePath
        }
    }

    It 'splits a Windows image that FAT32 cannot store instead of copying it' {
        Write-TestSparseFile -Path (Join-Path -Path $script:IsoRoot -ChildPath 'sources\install.wim') -Length 5GB

        New-WUBootableUsbDisk -ImagePath $script:ImagePath -DiskNumber $script:UsbDiskNumber -Confirm:$false

        Join-Path -Path $script:UsbRoot -ChildPath 'sources\install.swm' | Should -Exist
        Join-Path -Path $script:UsbRoot -ChildPath 'sources\install.wim' | Should -Not -Exist
        Join-Path -Path $script:UsbRoot -ChildPath 'EFI\BOOT\bootx64.efi' | Should -Exist
    }

    It 'rejects any other file that FAT32 cannot store before erasing the disk' {
        Write-TestSparseFile -Path (Join-Path -Path $script:IsoRoot -ChildPath 'casper\filesystem.squashfs') -Length 5GB

        { New-WUBootableUsbDisk -ImagePath $script:ImagePath -DiskNumber $script:UsbDiskNumber -Confirm:$false } |
            Should -Throw '*FAT32 cannot store*filesystem.squashfs*'

        Should -Invoke -CommandName Clear-Disk -ModuleName PSWinUtil -Times 0 -Exactly
        Should -Invoke -CommandName Dismount-DiskImage -ModuleName PSWinUtil -Times 1 -Exactly
    }

    It 'rejects content that does not fit on the USB disk before erasing it' {
        $script:DiskSize = 3

        { New-WUBootableUsbDisk -ImagePath $script:ImagePath -DiskNumber $script:UsbDiskNumber -Confirm:$false } |
            Should -Throw '*needs 4 bytes*provides 3 bytes*'

        Should -Invoke -CommandName Clear-Disk -ModuleName PSWinUtil -Times 0 -Exactly
        Should -Invoke -CommandName Dismount-DiskImage -ModuleName PSWinUtil -Times 1 -Exactly
    }

    It 'dismounts the image when copying fails' {
        Write-TestSparseFile -Path (Join-Path -Path $script:IsoRoot -ChildPath 'sources\install.wim') -Length 5GB
        Mock -CommandName Split-WindowsImage -ModuleName PSWinUtil -MockWith { throw 'split failed' }

        { New-WUBootableUsbDisk -ImagePath $script:ImagePath -DiskNumber $script:UsbDiskNumber -Confirm:$false } |
            Should -Throw '*split failed*'

        Should -Invoke -CommandName Dismount-DiskImage -ModuleName PSWinUtil -Times 1 -Exactly
    }

    It 'keeps the disk and dismounts the image when the ISO has no UEFI boot loader' {
        Remove-Item -LiteralPath (Join-Path -Path $script:IsoRoot -ChildPath 'EFI') -Recurse -Force

        { New-WUBootableUsbDisk -ImagePath $script:ImagePath -DiskNumber $script:UsbDiskNumber -Confirm:$false } |
            Should -Throw '*no UEFI boot loader*'

        Should -Invoke -CommandName Clear-Disk -ModuleName PSWinUtil -Times 0 -Exactly
        Should -Invoke -CommandName Dismount-DiskImage -ModuleName PSWinUtil -Times 1 -Exactly
    }

    It 'writes to the only connected USB disk when no disk number is specified' {
        Mock -CommandName Get-Disk -ModuleName PSWinUtil -ParameterFilter { -not $PesterBoundParameters.ContainsKey('Number') } -MockWith {
            [pscustomobject]@{ Number = 8; FriendlyName = 'Internal Disk'; BusType = 'SATA'; Size = 512GB }
            [pscustomobject]@{ Number = 9; FriendlyName = 'Test Flash Drive'; BusType = 'USB'; Size = 16GB; PartitionStyle = 'GPT' }
        }

        New-WUBootableUsbDisk -ImagePath $script:ImagePath -Confirm:$false

        Should -Invoke -CommandName Clear-Disk -ModuleName PSWinUtil -Times 1 -Exactly -ParameterFilter { $Number -eq 9 }
    }

    It 'mounts nothing when no disk number is specified and several USB disks are connected' {
        Mock -CommandName Get-Disk -ModuleName PSWinUtil -ParameterFilter { -not $PesterBoundParameters.ContainsKey('Number') } -MockWith {
            [pscustomobject]@{ Number = 7; FriendlyName = 'Backup Drive'; BusType = 'USB'; Size = 1TB }
            [pscustomobject]@{ Number = 9; FriendlyName = 'Test Flash Drive'; BusType = 'USB'; Size = 16GB }
        }

        { New-WUBootableUsbDisk -ImagePath $script:ImagePath -Confirm:$false } |
            Should -Throw '*More than one USB disk*'

        Should -Invoke -CommandName Mount-DiskImage -ModuleName PSWinUtil -Times 0 -Exactly
    }

    It 'returns the written volume when requested' {
        $volume = New-WUBootableUsbDisk -ImagePath $script:ImagePath -DiskNumber $script:UsbDiskNumber -PassThru -Confirm:$false

        "$($volume.DriveLetter)" | Should -Be $script:UsbDriveLetter
    }

    It 'rejects a file that is not an ISO image' {
        $textPath = Join-Path -Path $TestDrive -ChildPath 'image.txt'
        Write-TestFile -Path $textPath

        { New-WUBootableUsbDisk -ImagePath $textPath -DiskNumber $script:UsbDiskNumber -Confirm:$false } |
            Should -Throw '*not an ISO image file*'

        Should -Invoke -CommandName Mount-DiskImage -ModuleName PSWinUtil -Times 0 -Exactly
    }

    It 'rejects a disk that is not connected through USB' {
        Mock -CommandName Get-Disk -ModuleName PSWinUtil -MockWith {
            [pscustomobject]@{
                Number = $Number | Select-Object -First 1
                FriendlyName = 'Internal Disk'
                BusType = 'NVMe'
            }
        }

        { New-WUBootableUsbDisk -ImagePath $script:ImagePath -DiskNumber $script:InternalDiskNumber -Confirm:$false } |
            Should -Throw '*not a USB disk*'

        Should -Invoke -CommandName Mount-DiskImage -ModuleName PSWinUtil -Times 0 -Exactly
    }

    It 'mounts and erases nothing when previewing the write' {
        New-WUBootableUsbDisk -ImagePath $script:ImagePath -DiskNumber $script:UsbDiskNumber -WhatIf

        Should -Invoke -CommandName Mount-DiskImage -ModuleName PSWinUtil -Times 0 -Exactly
        Should -Invoke -CommandName Clear-Disk -ModuleName PSWinUtil -Times 0 -Exactly
    }
}
