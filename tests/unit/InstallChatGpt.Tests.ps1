BeforeAll {
    . (Join-Path -Path $PSScriptRoot -ChildPath '../TestBootstrap.ps1')
}

Describe 'Install-WUChatGpt' {
    It 'delegates ChatGPT to the Microsoft Store source' {
        Mock -CommandName Invoke-WUNativeCommand -ModuleName PSWinUtil -MockWith {}

        Install-WUChatGpt -Confirm:$false

        # The Microsoft Store product ID needs the msstore source.
        Should -Invoke -CommandName Invoke-WUNativeCommand -ModuleName PSWinUtil -Exactly -Times 1 -ParameterFilter {
            $Command -eq 'winget.exe' -and ($ArgumentList -join ' ') -like '*--id 9NT1R1C2HH7J --exact*' -and
            ($ArgumentList -join ' ') -like '*--source msstore*'
        }
    }

    It 'does not invoke the native package manager when previewing ChatGPT installation' {
        Mock -CommandName Invoke-WUNativeCommand -ModuleName PSWinUtil -MockWith {}

        Install-WUChatGpt -WhatIf

        Should -Invoke -CommandName Invoke-WUNativeCommand -ModuleName PSWinUtil -Exactly -Times 0
    }
}
