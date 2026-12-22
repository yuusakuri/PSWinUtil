BeforeAll {
    Import-Module (Join-Path -Path $PSScriptRoot -ChildPath '../../output/PSWinUtil/PSWinUtil.psd1') -Force
}

Describe 'Git commands' {
    BeforeEach {
        Mock Invoke-WUNativeCommand -ModuleName PSWinUtil {
            [PSWinUtil.NativeCommandResult]::new($true, 0, '', '')
        }
    }

    It 'fetches every remote only when All is set' {
        Invoke-WUGitFetch -All
        Should -Invoke Invoke-WUNativeCommand -ModuleName PSWinUtil -Times 1 -Exactly -ParameterFilter {
            $Command -eq 'git' -and ($ArgumentList[-2..-1] -join ' ') -eq 'fetch --all'
        }
    }

    It 'selects one submodule and forwards recursion' {
        Invoke-WUGitSubmoduleUpdate -SubmodulePath 'modules/example' -Recurse
        Should -Invoke Invoke-WUNativeCommand -ModuleName PSWinUtil -Times 1 -Exactly -ParameterFilter {
            ($ArgumentList[-5..-1] -join ' ') -eq 'update --init --recursive -- modules/example'
        }
    }

    It 'selects a safe force-push mode' {
        Invoke-WUGitPushForceWithLease -Branch 'review' -Confirm:$false
        Should -Invoke Invoke-WUNativeCommand -ModuleName PSWinUtil -Times 1 -Exactly -ParameterFilter {
            ($ArgumentList[-4..-1] -join ' ') -eq 'push --force-with-lease origin review'
        }
    }

    It 'passes no write commands under WhatIf' {
        Invoke-WUGitReset -Mode Hard -Revision HEAD -WhatIf
        Should -Invoke Invoke-WUNativeCommand -ModuleName PSWinUtil -Times 0 -Exactly
    }

    It 'returns changed paths with whitespace intact' {
        Mock Invoke-WUNativeCommand -ModuleName PSWinUtil {
            $output = ('a file.txt', 'folder/b.txt', '') -join [char]0
            [PSWinUtil.NativeCommandResult]::new($true, 0, $output, '')
        }
        $paths = @(Invoke-WUGitDiffFiles -Latest)
        $paths.Count | Should -Be 2
        $paths[0] | Should -Be 'a file.txt'
        Should -Invoke Invoke-WUNativeCommand -ModuleName PSWinUtil -Times 1 -Exactly -ParameterFilter {
            ($ArgumentList[-6..-1] -join ' ') -eq 'show --format= --name-only -z HEAD --'
        }
    }
}
