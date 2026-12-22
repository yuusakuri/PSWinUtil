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

Describe 'Google Japanese Input registration' {
    It 'updates an existing normalized Japanese entry only once' {
        $script:JapaneseLanguages = New-WinUserLanguageList -Language 'ja' -ErrorAction Stop
        $script:JapaneseLanguages[0].LanguageTag | Should -BeExactly 'ja'
        $inputTip = '0411:{D5A86FD5-5308-47EA-AD16-9C4EB160EC3C}{773EB24E-CA1D-4B1B-B420-FA985BB0B80D}'
        [void]$script:JapaneseLanguages[0].InputMethodTips.Remove($inputTip)
        Mock Test-Path -ModuleName PSWinUtil { $true } -ParameterFilter { $LiteralPath -like 'Registry::*\CTF\TIP\*' }
        Mock Get-WinUserLanguageList -ModuleName PSWinUtil { , $script:JapaneseLanguages }
        Mock New-WinUserLanguageList -ModuleName PSWinUtil {}
        Mock Set-WinUserLanguageList -ModuleName PSWinUtil {}

        Enable-WUGoogleJapaneseInput
        Enable-WUGoogleJapaneseInput

        $script:JapaneseLanguages | Should -HaveCount 1
        $script:JapaneseLanguages[0].InputMethodTips | Should -Contain $inputTip
        Should -Invoke New-WinUserLanguageList -ModuleName PSWinUtil -Times 0 -Exactly
        Should -Invoke Set-WinUserLanguageList -ModuleName PSWinUtil -Times 1 -Exactly
    }
}
