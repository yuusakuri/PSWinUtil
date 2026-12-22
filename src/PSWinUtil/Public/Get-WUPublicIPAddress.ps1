function Get-WUPublicIPAddress {
    <#
    .SYNOPSIS
    Gets the public IP address seen by the selected internet endpoint.

    .DESCRIPTION
    Gets the public IP address seen by the selected internet endpoint.

    .PARAMETER AddressFamily
    Selects the IPv4 or IPv6 address family.

    .EXAMPLE
    Get-WUPublicIPAddress

    Gets the public IP address seen by the selected internet endpoint.
    #>
    [CmdletBinding()]
    [OutputType([Net.IPAddress])]
    param(
        [ValidateSet('IPv4', 'IPv6')]
        [string]$AddressFamily = 'IPv4'
    )

    $uri = if ($AddressFamily -eq 'IPv6') { 'https://api6.ipify.org' } else { 'https://api.ipify.org' }
    $response = [string](Invoke-RestMethod -Uri $uri -TimeoutSec 15 -ErrorAction Stop)
    $address = $null
    if (-not [Net.IPAddress]::TryParse($response.Trim(), [ref]$address)) {
        throw 'The service did not return a valid IP address.'
    }
    $address
}
