BeforeAll {
    Import-Module (Join-Path -Path $PSScriptRoot -ChildPath '../../output/PSWinUtil/PSWinUtil.psd1') -Force
}

Describe 'Git history editing' {
    It 'does not run any Git commands under WhatIf' {
        Mock Invoke-WUNativeCommand -ModuleName PSWinUtil {}
        Invoke-WUGitCommitEdit -Revision HEAD -WhatIf
        Should -Invoke Invoke-WUNativeCommand -ModuleName PSWinUtil -Times 0 -Exactly
    }

    It 'marks one selected commit in the interactive rebase command' {
        Mock Invoke-WUNativeCommand -ModuleName PSWinUtil {
            $outputText = '398bf31797976511b4f3da342b37dd3ab8267a58 ffffffffffffffffffffffffffffffffffffffff'
            [PSWinUtil.NativeCommandResult]::new($true, 0, $outputText, '')
        }
        Invoke-WUGitCommitEdit -Revision HEAD
        Should -Invoke Invoke-WUNativeCommand -ModuleName PSWinUtil -Times 1 -Exactly -ParameterFilter {
            ($ArgumentList -join ' ') -match 'sequence.editor=sh .*398bf31797976511b4f3da342b37dd3ab8267a58 rebase --interactive --rebase-merges ffffff'
        }
    }
}
