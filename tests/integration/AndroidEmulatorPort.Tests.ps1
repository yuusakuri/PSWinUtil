BeforeAll {
    . (Join-Path -Path $PSScriptRoot -ChildPath '../TestBootstrap.ps1')

    # A fake adb.exe whose "devices" lists emulator-5554 as running. Hosted runners cannot boot a real emulator.
    $script:FakeDirectory = Join-Path -Path $TestDrive -ChildPath 'fake adb'
    New-Item -Path $script:FakeDirectory -ItemType Directory | Out-Null
    $fakeCommand = Join-Path -Path $repositoryRoot -ChildPath 'artifacts/bin/PSWinUtil.FakeCommand/net472/PSWinUtil.FakeCommand.exe'
    Copy-Item -LiteralPath $fakeCommand -Destination (Join-Path -Path $script:FakeDirectory -ChildPath 'adb.exe')

    function Test-TestPortFree {
        param(
            [System.Net.IPAddress]$Address,
            [int]$Port
        )

        $listener = [System.Net.Sockets.TcpListener]::new($Address, $Port)
        try {
            $listener.Start()
            $true
        } catch [System.Net.Sockets.SocketException] {
            $false
        } finally {
            $listener.Stop()
        }
    }

    function Get-TestFreeConsolePort {
        # Finds a console port whose console and adb ports are free on both loopback addresses.
        $addresses = @([System.Net.IPAddress]::Loopback)
        if ([System.Net.Sockets.Socket]::OSSupportsIPv6) {
            $addresses += [System.Net.IPAddress]::IPv6Loopback
        }
        foreach ($consolePort in 5556..5682 | Where-Object { $_ % 2 -eq 0 }) {
            $free = @(
                foreach ($address in $addresses) {
                    Test-TestPortFree -Address $address -Port $consolePort
                    Test-TestPortFree -Address $address -Port ($consolePort + 1)
                }
            )
            if ($free -notcontains $false) {
                return $consolePort
            }
        }
        throw 'No Android emulator console port is free on this machine.'
    }
}

Describe 'Test-WUAndroidEmulatorPort against real listeners' {
    BeforeEach {
        $script:SavedPath = $env:Path
        $env:Path = "$script:FakeDirectory;$env:Path"
        $script:ConsolePort = Get-TestFreeConsolePort
        $script:Listener = $null
    }

    AfterEach {
        if ($null -ne $script:Listener) {
            $script:Listener.Stop()
        }
        $env:Path = $script:SavedPath
    }

    It 'reports a port as available when nothing listens on it or on its adb port' {
        Test-WUAndroidEmulatorPort -Port $script:ConsolePort | Should -BeTrue
    }

    It 'reports the console port of an emulator that adb lists as unavailable' {
        Test-WUAndroidEmulatorPort -Port 5554 | Should -BeFalse
    }

    It 'reports a port as unavailable while a listener holds <Held> on <Address>' -ForEach @(
        @{ Held = 'the console port'; Offset = 0; Address = 'IPv4 loopback' }
        @{ Held = 'the adb port'; Offset = 1; Address = 'IPv4 loopback' }
        @{ Held = 'the console port'; Offset = 0; Address = 'IPv6 loopback' }
    ) {
        $listenAddress = [System.Net.IPAddress]::Loopback
        if ($Address -eq 'IPv6 loopback') {
            if (-not [System.Net.Sockets.Socket]::OSSupportsIPv6) {
                Set-ItResult -Skipped -Because 'this machine does not support IPv6'
                return
            }
            $listenAddress = [System.Net.IPAddress]::IPv6Loopback
        }
        $script:Listener = [System.Net.Sockets.TcpListener]::new($listenAddress, $script:ConsolePort + $Offset)
        if ($listenAddress.AddressFamily -eq [System.Net.Sockets.AddressFamily]::InterNetworkV6) {
            $script:Listener.Server.DualMode = $false
        }
        $script:Listener.Start()

        Test-WUAndroidEmulatorPort -Port $script:ConsolePort | Should -BeFalse
    }
}
