BeforeAll {
    Import-Module (Join-Path -Path $PSScriptRoot -ChildPath '../../output/PSWinUtil/PSWinUtil.psd1') -Force
}

Describe 'Windows network commands' {
    It 'returns an available TCP port' {
        Get-WUUnusedPort | Should -BeGreaterThan 0
    }

    It 'uses the selected public IP service' {
        Mock Invoke-RestMethod -ModuleName PSWinUtil { '2001:db8::1' }
        (Get-WUPublicIPAddress -AddressFamily IPv6).IPAddressToString | Should -Be '2001:db8::1'
        Should -Invoke Invoke-RestMethod -ModuleName PSWinUtil -Times 1 -Exactly -ParameterFilter { $Uri -eq 'https://api6.ipify.org' }
    }

    It 'does not launch netsh under WhatIf' {
        Mock Invoke-WUNativeCommand -ModuleName PSWinUtil {}
        Start-WUHostPacketCapture -IPAddress '192.0.2.10' -LiteralPath (Join-Path $TestDrive 'capture.etl') -WhatIf
        Should -Invoke Invoke-WUNativeCommand -ModuleName PSWinUtil -Times 0 -Exactly
    }
}
