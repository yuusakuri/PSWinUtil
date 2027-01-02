function Start-WUHostPacketCapture {
    [CmdletBinding(SupportsShouldProcess = $true)]
    [OutputType([IO.FileInfo])]
    param(
        [Parameter(Mandatory = $true)]
        [ValidateNotNull()]
        [Net.IPAddress]$IPAddress,

        [Parameter(Mandatory = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$LiteralPath,

        [ValidateRange(1, 3600)]
        [int]$DurationSeconds = 30,

        [ValidateRange(16, 4096)]
        [int]$MaximumSizeMB = 128
    )

    if (-not $PSCmdlet.ShouldProcess($IPAddress, 'Captures local Windows network traffic for a selected host')) {
        return
    }

    $file = ConvertTo-WUFullPath -Path $LiteralPath
    if ([IO.Path]::GetExtension($file) -ne '.etl' -or (Test-Path -LiteralPath $file)) {
        throw 'Choose a new path with an .etl extension.'
    }
    $family = if ($IPAddress.AddressFamily -eq [Net.Sockets.AddressFamily]::InterNetworkV6) { 'IPv6' } else { 'IPv4' }
    $arguments = @('trace', 'start', 'capture=yes', 'report=no', 'persistent=no', "tracefile=$file", "maxsize=$MaximumSizeMB", "$family.Address=$IPAddress")
    [void](Invoke-WUNativeCommand -Command 'netsh.exe' -ArgumentList $arguments -WhatIf:$false -Confirm:$false -ErrorAction Stop)
    try {
        Start-Sleep -Seconds $DurationSeconds
    } finally {
        [void](Invoke-WUNativeCommand -Command 'netsh.exe' -ArgumentList @('trace', 'stop') -WhatIf:$false -Confirm:$false -ErrorAction Stop)
    }
    Get-Item -LiteralPath $file
}
