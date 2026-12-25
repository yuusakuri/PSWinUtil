BeforeAll {
    . (Join-Path -Path $PSScriptRoot -ChildPath '../TestBootstrap.ps1')
}

# The network cmdlets change the machine's real adapters, so a spy records what each command would ask Windows to do.
Describe 'Set-WUStaticIPAddress' {
    BeforeEach {
        $script:Assigned = [Collections.Generic.List[hashtable]]::new()
        Mock New-NetIPAddress -ModuleName PSWinUtil {
            $script:Assigned.Add(@{
                    InterfaceIndex = $InterfaceIndex
                    IPAddress = $IPAddress
                    PrefixLength = $PrefixLength
                    DefaultGateway = $DefaultGateway
                })
        }
    }

    It 'assigns an IPv4 address with prefix length <PrefixLength>' -ForEach @(
        @{ PrefixLength = 1 }
        @{ PrefixLength = 24 }
        @{ PrefixLength = 32 }
    ) {
        Set-WUStaticIPAddress -InterfaceIndex 12 -IPAddress '192.168.10.20' -PrefixLength $PrefixLength -DefaultGateway '192.168.10.1'

        $script:Assigned | Should -HaveCount 1
        $script:Assigned[0].InterfaceIndex | Should -Be 12
        $script:Assigned[0].IPAddress | Should -BeExactly '192.168.10.20'
        $script:Assigned[0].PrefixLength | Should -Be $PrefixLength
        $script:Assigned[0].DefaultGateway | Should -BeExactly '192.168.10.1'
    }

    It 'rejects prefix length <PrefixLength>' -ForEach @(
        @{ PrefixLength = 0 }
        @{ PrefixLength = 33 }
    ) {
        { Set-WUStaticIPAddress -InterfaceIndex 12 -IPAddress '192.168.10.20' -PrefixLength $PrefixLength } | Should -Throw
        $script:Assigned | Should -HaveCount 0
    }

    It 'rejects an IPv6 <Parameter>' -ForEach @(
        @{ Parameter = 'address'; Address = 'fd00::20'; Gateway = $null }
        @{ Parameter = 'gateway'; Address = '192.168.10.20'; Gateway = 'fd00::1' }
    ) {
        $parameters = @{ InterfaceIndex = 12; IPAddress = $Address; PrefixLength = 24 }
        if ($Gateway) { $parameters.DefaultGateway = $Gateway }

        { Set-WUStaticIPAddress @parameters } | Should -Throw '*IPv4 addresses*'
        $script:Assigned | Should -HaveCount 0
    }

    It 'assigns no address with WhatIf' {
        Set-WUStaticIPAddress -InterfaceIndex 12 -IPAddress '192.168.10.20' -PrefixLength 24 -WhatIf

        $script:Assigned | Should -HaveCount 0
    }
}

Describe 'Set-WUGoogleDns' {
    BeforeEach {
        $script:DnsServers = @{ IPv4 = @('192.168.10.1'); IPv6 = @('fd00::1') }
        # The real cmdlets take arrays of interfaces and address families; the fake serves one of each.
        Mock Get-DnsClientServerAddress -ModuleName PSWinUtil {
            $family = [string]@($AddressFamily)[0]
            [pscustomobject]@{ InterfaceIndex = @($InterfaceIndex)[0]; AddressFamily = $family; ServerAddresses = $script:DnsServers[$family] }
        }
        Mock Set-DnsClientServerAddress -ModuleName PSWinUtil -RemoveParameterType InputObject {
            $script:DnsServers[@($InputObject)[0].AddressFamily] = @($ServerAddresses)
        }
    }

    It 'replaces the <AddressFamily> servers with Google Public DNS and reports the previous ones' -ForEach @(
        @{ AddressFamily = 'IPv4'; Previous = '192.168.10.1'; Expected = @('8.8.8.8', '8.8.4.4') }
        @{ AddressFamily = 'IPv6'; Previous = 'fd00::1'; Expected = @('2001:4860:4860::8888', '2001:4860:4860::8844') }
    ) {
        $result = Set-WUGoogleDns -InterfaceIndex 12 -AddressFamily $AddressFamily

        $script:DnsServers[$AddressFamily] | Should -Be $Expected
        $result.PreviousAddress | Should -Be $Previous
        $result.ServerAddress | Should -Be $Expected
    }

    It 'keeps the servers with WhatIf' {
        Set-WUGoogleDns -InterfaceIndex 12 -WhatIf

        $script:DnsServers.IPv4 | Should -Be '192.168.10.1'
    }
}

Describe 'Set-WUHostName' {
    BeforeEach {
        $script:HostName = 'OLD-NAME'
        Mock Rename-Computer -ModuleName PSWinUtil { $script:HostName = $NewName }
    }

    It 'renames the computer' {
        Set-WUHostName -Name 'NEW-NAME'

        $script:HostName | Should -BeExactly 'NEW-NAME'
    }

    It 'keeps the name with WhatIf' {
        Set-WUHostName -Name 'NEW-NAME' -WhatIf

        $script:HostName | Should -BeExactly 'OLD-NAME'
    }
}
