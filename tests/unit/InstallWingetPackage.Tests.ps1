BeforeAll {
    . (Join-Path -Path $PSScriptRoot -ChildPath '../TestBootstrap.ps1')
}

Describe 'Install-WUWingetPackage' {
    BeforeEach {
        Mock -CommandName Invoke-WUNativeCommand -ModuleName PSWinUtil -MockWith {
            InModuleScope -ModuleName PSWinUtil -Parameters @{ Arguments = $ArgumentList } {
                $script:CapturedWingetArguments = @($Arguments)
            }
            [PSWinUtil.NativeCommandResult]::new($true, 0, $null, $null)
        }
    }

    It 'installs an exact package and accepts both agreements' {
        Install-WUWingetPackage -Id 'Microsoft.PowerShell'
        $capturedArguments = InModuleScope -ModuleName PSWinUtil {
            $script:CapturedWingetArguments
        }

        $capturedArguments -join '|' | Should -Be (
            'install|--id|Microsoft.PowerShell|--exact|' +
            '--accept-source-agreements|--accept-package-agreements'
        )
    }

    It 'passes a wrapper package override and version to WinGet' {
        Install-WUPython -PackageId 'Python.Python.3.14' -Version '3.14.1' -Confirm:$false
        $capturedArguments = InModuleScope -ModuleName PSWinUtil {
            $script:CapturedWingetArguments
        }

        $capturedArguments -join '|' | Should -Be (
            'install|--id|Python.Python.3.14|--exact|' +
            '--accept-source-agreements|--accept-package-agreements|--version|3.14.1'
        )
    }

    It 'passes the source, scope, and installer override to WinGet' {
        Install-WUWingetPackage -Id 'Git.GCM' -Source 'winget' -Scope 'user' -Override '--wait --add "A B"'
        $capturedArguments = InModuleScope -ModuleName PSWinUtil {
            $script:CapturedWingetArguments
        }

        $capturedArguments -join '|' | Should -Be (
            'install|--id|Git.GCM|--exact|--accept-source-agreements|--accept-package-agreements|' +
            '--source|winget|--scope|user|--override|--wait --add "A B"'
        )
    }

    It 'refuses a source or scope that WinGet does not offer' {
        { Install-WUWingetPackage -Id 'Git.GCM' -Source 'community' } | Should -Throw
        { Install-WUWingetPackage -Id 'Git.GCM' -Scope 'system' } | Should -Throw
        Should -Invoke -CommandName Invoke-WUNativeCommand -ModuleName PSWinUtil -Times 0 -Exactly
    }

    It 'does not install a package when previewing installation' {
        InModuleScope -ModuleName PSWinUtil {
            function script:winget.exe {
                throw 'Previewing installation must not execute the package manager.'
            }
        }

        { Install-WUWingetPackage -Id 'Microsoft.PowerShell' -WhatIf } | Should -Not -Throw
    }

    It 'reports the exit code when winget fails' {
        Mock -CommandName Invoke-WUNativeCommand -ModuleName PSWinUtil -MockWith {
            throw 'winget.exe failed with exit code 42'
        }

        {
            Install-WUWingetPackage -Id 'Microsoft.PowerShell'
        } | Should -Throw '*exit code 42*'
    }
}
