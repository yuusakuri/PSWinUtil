function Set-WUGoogleDns {
    <#
    .SYNOPSIS
    Sets Google Public DNS on a selected network interface.

    .DESCRIPTION
    Sets Google Public DNS on a selected network interface.

    .PARAMETER InterfaceIndex
    Specifies the Windows network interface index.

    .PARAMETER AddressFamily
    Selects the IPv4 or IPv6 address family.

    .EXAMPLE
    Set-WUGoogleDns -InterfaceIndex 12

    Sets Google Public DNS on a selected network interface.
    #>
    [Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSUseSingularNouns', '', Justification = 'DNS is the service name.')]
    [CmdletBinding(SupportsShouldProcess = $true)]
    [OutputType([pscustomobject])]
    param(
        [Parameter(Mandatory = $true)]
        [ValidateRange(1, 2147483647)]
        [uint32]$InterfaceIndex,

        [ValidateSet('IPv4', 'IPv6')]
        [string]$AddressFamily = 'IPv4'
    )

    if (-not $PSCmdlet.ShouldProcess("interface $InterfaceIndex ($AddressFamily)", 'Sets Google Public DNS on a selected network interface')) {
        return
    }

    $configuration = Get-DnsClientServerAddress -InterfaceIndex $InterfaceIndex -AddressFamily $AddressFamily -ErrorAction Stop
    $address = if ($AddressFamily -eq 'IPv4') {
        @('8.8.8.8', '8.8.4.4')
    } else {
        @('2001:4860:4860::8888', '2001:4860:4860::8844')
    }
    $previous = @($configuration.ServerAddresses)
    Set-DnsClientServerAddress -InputObject $configuration -ServerAddresses $address -Confirm:$false -ErrorAction Stop
    [pscustomobject]@{
        InterfaceIndex = $InterfaceIndex
        AddressFamily = $AddressFamily
        PreviousAddress = $previous
        ServerAddress = $address
    }
}
