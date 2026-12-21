function Start-WUHostPacketCapture {
    <#
    .SYNOPSIS
    Captures local Windows network traffic for a selected host.

    .DESCRIPTION
    Captures local Windows network traffic for a selected host.

    .PARAMETER IPAddress
    Specifies the IP address.

    .PARAMETER LiteralPath
    Specifies a file system path without wildcard expansion.

    .PARAMETER DurationSeconds
    Specifies the capture duration in seconds.

    .PARAMETER MaximumSizeMB
    Limits the capture file size in megabytes.

    .EXAMPLE
    Start-WUHostPacketCapture -IPAddress 192.0.2.10 -LiteralPath '.\traffic.etl'

    Captures local Windows network traffic for a selected host.
    #>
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
