BeforeAll {
    . (Join-Path -Path $PSScriptRoot -ChildPath '../TestBootstrap.ps1')
}

Describe 'Writing a raw USB disk image' {
    It 'does not look up or write to a USB disk under WhatIf' {
        # A disk lookup would find a different disk and fail, so the preview must stop before it.
        Mock Get-WUUsbDisk -ModuleName PSWinUtil {
            [pscustomobject]@{ SerialNumber = 'Different'; IsReadOnly = $false; IsOffline = $false }
        }

        { Write-WUUsbDiskImage -LiteralPath 'preview.img' -DiskNumber 7 -SerialNumber 'USB123' -WhatIf } | Should -Not -Throw
    }

    It 'stops before opening the disk when its serial does not match' {
        Mock Get-WUUsbDisk -ModuleName PSWinUtil {
            [pscustomobject]@{ SerialNumber = 'Different'; IsReadOnly = $false; IsOffline = $false }
        }
        { Write-WUUsbDiskImage -LiteralPath 'preview.img' -DiskNumber 7 -SerialNumber 'USB123' -Confirm:$false } |
            Should -Throw '*serial number does not match*'
    }
}
