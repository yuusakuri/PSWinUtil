function Get-WUUnusedPort {
    <#
    .SYNOPSIS
    Gets a locally available TCP port.

    .DESCRIPTION
    Gets a locally available TCP port.

    .PARAMETER AddressFamily
    Selects the IPv4 or IPv6 address family.

    .EXAMPLE
    Get-WUUnusedPort

    Gets a locally available TCP port.
    #>
    [CmdletBinding()]
    [OutputType([int])]
    param(
        [ValidateSet('IPv4', 'IPv6')]
        [string]$AddressFamily = 'IPv4'
    )

    $address = if ($AddressFamily -eq 'IPv6') { [Net.IPAddress]::IPv6Loopback } else { [Net.IPAddress]::Loopback }
    $listener = [Net.Sockets.TcpListener]::new($address, 0)
    try {
        $listener.Start()
        $listener.LocalEndpoint.Port
    } finally {
        $listener.Stop()
    }
}
