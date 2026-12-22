BeforeAll {
    Import-Module (Join-Path -Path $PSScriptRoot -ChildPath '../../output/PSWinUtil/PSWinUtil.psd1') -Force
}

Describe 'Writing a raw USB disk image' {
    It 'does not look up or write to a USB disk under WhatIf' {
        Mock Get-WUUsbDisk -ModuleName PSWinUtil {}
        Write-WUUsbDiskImage -LiteralPath 'preview.img' -DiskNumber 7 -SerialNumber 'USB123' -WhatIf
        Should -Invoke Get-WUUsbDisk -ModuleName PSWinUtil -Times 0 -Exactly
    }

    It 'stops before opening the disk when its serial does not match' {
        Mock Get-WUUsbDisk -ModuleName PSWinUtil {
            [pscustomobject]@{ SerialNumber = 'Different'; IsReadOnly = $false; IsOffline = $false }
        }
        { Write-WUUsbDiskImage -LiteralPath 'preview.img' -DiskNumber 7 -SerialNumber 'USB123' -Confirm:$false } |
            Should -Throw '*serial number does not match*'
    }
}
