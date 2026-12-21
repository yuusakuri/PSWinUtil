BeforeAll {
    . (Join-Path -Path $PSScriptRoot -ChildPath '../UnitTestBootstrap.ps1')
}

Describe 'desktop installers' {
    It 'uses the expected package in <Installer>' -TestCases @(
        @{ Installer = 'Install-WUFirefox'; PackageId = 'Mozilla.Firefox' }
        @{ Installer = 'Install-WUAdobeAcrobatReader'; PackageId = 'Adobe.Acrobat.Reader.64-bit' }
        @{ Installer = 'Install-WUBrave'; PackageId = 'Brave.Brave' }
        @{ Installer = 'Install-WUChromium'; PackageId = 'eloston.ungoogled-chromium' }
        @{ Installer = 'Install-WUClaudeDesktop'; PackageId = 'Anthropic.Claude' }
        @{ Installer = 'Install-WUDiscord'; PackageId = 'Discord.Discord' }
        @{ Installer = 'Install-WUDropbox'; PackageId = 'Dropbox.Dropbox' }
        @{ Installer = 'Install-WUGoogleDrive'; PackageId = 'Google.GoogleDrive' }
        @{ Installer = 'Install-WUMegaSync'; PackageId = 'Mega.MEGASync' }
        @{ Installer = 'Install-WUThunderbird'; PackageId = 'Mozilla.Thunderbird' }
        @{ Installer = 'Install-WUWebex'; PackageId = 'Cisco.Webex' }
        @{ Installer = 'Install-WUZoom'; PackageId = 'Zoom.Zoom' }
        @{ Installer = 'Install-WUOneDrive'; PackageId = 'Microsoft.OneDrive' }
        @{ Installer = 'Install-WUMicrosoftTeams'; PackageId = 'Microsoft.Teams' }
        @{ Installer = 'Install-WUPhraseExpress'; PackageId = 'BartelsMedia.PhraseExpress' }
        @{ Installer = 'Install-WUChromeRemoteDesktopHost'; PackageId = 'Google.ChromeRemoteDesktopHost' }
        @{ Installer = 'Install-WUSlack'; PackageId = 'SlackTechnologies.Slack' }
        @{ Installer = 'Install-WUTorBrowser'; PackageId = 'TorProject.TorBrowser' }
    ) {
        Mock -CommandName Install-WUWingetPackage -ModuleName PSWinUtil -MockWith {}

        & $Installer -WhatIf -Confirm:$false

        Should -Invoke -CommandName Install-WUWingetPackage -ModuleName PSWinUtil -Exactly -Times 1 -ParameterFilter {
            $Id -eq $PackageId -and $WhatIf -and -not $Confirm
        }
    }

    It 'delegates ChatGPT to the Microsoft Store source' {
        Mock -CommandName Invoke-WUNativeCommand -ModuleName PSWinUtil -MockWith {}

        Install-WUChatGpt -Confirm:$false

        Should -Invoke -CommandName Invoke-WUNativeCommand -ModuleName PSWinUtil -Exactly -Times 1 -ParameterFilter {
            $Command -eq 'winget.exe' -and ($ArgumentList -join ' ') -like '*--id 9NT1R1C2HH7J --exact --source msstore*'
        }
    }

    It 'does not invoke the native package manager when previewing ChatGPT installation' {
        Mock -CommandName Invoke-WUNativeCommand -ModuleName PSWinUtil -MockWith {}

        Install-WUChatGpt -WhatIf

        Should -Invoke -CommandName Invoke-WUNativeCommand -ModuleName PSWinUtil -Exactly -Times 0
    }
}
