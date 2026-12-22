function Set-WUStaticIPAddress {
    <#
    .SYNOPSIS
    Assigns a static IPv4 address to a Windows network interface.

    .DESCRIPTION
    Assigns a static IPv4 address to a Windows network interface.

    .PARAMETER InterfaceIndex
    Specifies the Windows network interface index.

    .PARAMETER IPAddress
    Specifies the IP address.

    .PARAMETER PrefixLength
    Specifies the IPv4 subnet prefix length.

    .PARAMETER DefaultGateway
    Specifies the optional IPv4 default gateway.

    .EXAMPLE
    Set-WUStaticIPAddress -InterfaceIndex 12 -IPAddress 192.0.2.10 -PrefixLength 24 -WhatIf

    Assigns a static IPv4 address to a Windows network interface.
    #>
    [CmdletBinding(SupportsShouldProcess = $true)]
    param(
        [Parameter(Mandatory = $true)]
        [ValidateRange(1, 2147483647)]
        [uint32]$InterfaceIndex,

        [Parameter(Mandatory = $true)]
        [ValidateNotNull()]
        [Net.IPAddress]$IPAddress,

        [Parameter(Mandatory = $true)]
        [ValidateRange(1, 32)]
        [byte]$PrefixLength,

        [Net.IPAddress]$DefaultGateway
    )

    if (-not $PSCmdlet.ShouldProcess("interface $InterfaceIndex", 'Assigns a static IPv4 address to a Windows network interface')) {
        return
    }

    if ($IPAddress.AddressFamily -ne [Net.Sockets.AddressFamily]::InterNetwork -or
        ($DefaultGateway -and $DefaultGateway.AddressFamily -ne [Net.Sockets.AddressFamily]::InterNetwork)) {
        throw 'Specify IPv4 addresses for IPAddress and DefaultGateway.'
    }
    $parameters = @{
        InterfaceIndex = $InterfaceIndex
        IPAddress = $IPAddress.IPAddressToString
        PrefixLength = $PrefixLength
        Confirm = $false
        ErrorAction = 'Stop'
    }
    if ($DefaultGateway) {
        $parameters.DefaultGateway = $DefaultGateway.IPAddressToString
    }
    New-NetIPAddress @parameters
}
