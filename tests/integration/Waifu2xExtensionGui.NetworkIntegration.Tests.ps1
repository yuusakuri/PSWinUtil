BeforeAll {
    . (Join-Path -Path $PSScriptRoot -ChildPath '../UnitTestBootstrap.ps1')
}

Describe 'Waifu2x-Extension-GUI publisher release' -Tag Network, Online {
    It 'selects the published full Windows archive with a digest' {
        Mock -CommandName Invoke-WUHttpFileDownload -ModuleName PSWinUtil -MockWith {
            throw 'Reached the full archive download.'
        }

        {
            Install-WUWaifu2xExtensionGui -Destination $TestDrive -Confirm:$false
        } | Should -Throw '*Reached the full archive download*'
        Should -Invoke -CommandName Invoke-WUHttpFileDownload -ModuleName PSWinUtil -Times 1 -Exactly -ParameterFilter {
            "$Uri" -match '^https://github\.com/AaronFeng753/Waifu2x-Extension-GUI/releases/download/(v[\d.]+)/Waifu2x-Extension-GUI-\1-Win64\.7z$'
        }
    }
}
