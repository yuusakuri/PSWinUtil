BeforeAll {
    . (Join-Path -Path $PSScriptRoot -ChildPath '../UnitTestBootstrap.ps1')
}

Describe 'Confirm-WUAction' {
    It 'offers Yes and No with No as the default' {
        Mock Invoke-WUHostChoicePrompt -ModuleName PSWinUtil { 1 }

        $result = Confirm-WUAction -Message 'Remove the cache?'

        $result | Should -BeFalse
        Should -Invoke Invoke-WUHostChoicePrompt -ModuleName PSWinUtil -Times 1 -Exactly -ParameterFilter {
            $Message -eq 'Remove the cache?' -and
            $Caption -eq 'Confirm' -and
            (@($Choice.Label) -join ',') -eq '&Yes,&No' -and
            $DefaultChoice -eq 1
        }
    }

    It 'returns true when Yes is selected' {
        Mock Invoke-WUHostChoicePrompt -ModuleName PSWinUtil { 0 }

        Confirm-WUAction | Should -BeTrue
    }

    It 'selects Yes on Enter when Yes is the default' {
        Mock Invoke-WUHostChoicePrompt -ModuleName PSWinUtil { $DefaultChoice }

        Confirm-WUAction -Default Yes | Should -BeTrue
        Should -Invoke Invoke-WUHostChoicePrompt -ModuleName PSWinUtil -Times 1 -Exactly -ParameterFilter { $DefaultChoice -eq 0 }
    }
}
