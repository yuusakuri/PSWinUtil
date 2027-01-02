function Repair-WUUsbDisk {
    [CmdletBinding(SupportsShouldProcess = $true)]
    param(
        [Parameter(Position = 0, ValueFromPipeline = $true, ValueFromPipelineByPropertyName = $true)]
        [Alias('Number')]
        [ValidateRange(0, [int]::MaxValue)]
        [int[]]$DiskNumber
    )

    process {
        $targetDiskNumbers = $DiskNumber
        if (-not $PSBoundParameters.ContainsKey('DiskNumber')) {
            $targetDiskNumbers = Get-Disk -ErrorAction Stop |
                Where-Object { $_.BusType -eq 'USB' } |
                Select-Object -ExpandProperty Number
        }

        if ($null -eq $targetDiskNumbers) {
            Write-Error -Message 'No USB disk is connected.' -Category ObjectNotFound
            return
        }

        foreach ($currentDiskNumber in $targetDiskNumbers) {
            try {
                $disk = Get-WUUsbDisk -DiskNumber $currentDiskNumber
                $target = "Disk $currentDiskNumber ($($disk.FriendlyName))"
                if ($PSCmdlet.ShouldProcess($target, 'Bring online, clear read-only, and assign drive letters')) {
                    Enable-WUUsbDisk -Disk $disk
                    Enable-WUUsbPartition -DiskNumber $currentDiskNumber
                }
            } catch {
                Write-Error -ErrorRecord $_
            }
        }
    }
}
