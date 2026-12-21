BeforeAll {
    . (Join-Path -Path $PSScriptRoot -ChildPath '../UnitTestBootstrap.ps1')
}

Describe 'Install-WUAndroidStudio' {
    BeforeEach {
        Mock -CommandName Assert-WUCommand -ModuleName PSWinUtil
        Mock -CommandName Invoke-WUNativeCommand -ModuleName PSWinUtil -MockWith {
            [PSWinUtil.NativeCommandResult]::new($true, 0, 'Package manager output', '')
        }
    }

    It 'requests the exact Android Studio package through WinGet' {
        $result = Install-WUAndroidStudio -Confirm:$false

        $result | Should -BeNullOrEmpty
        Should -Invoke -CommandName Invoke-WUNativeCommand -ModuleName PSWinUtil -Times 1 -Exactly -ParameterFilter {
            $Command -eq 'winget.exe' -and
            ($ArgumentList -join '|') -eq 'install|--id|Google.AndroidStudio|--exact|--accept-source-agreements|--accept-package-agreements'
        }
    }

    It 'does not run WinGet when previewing installation' {
        Install-WUAndroidStudio -WhatIf

        Should -Invoke -CommandName Invoke-WUNativeCommand -ModuleName PSWinUtil -Times 0 -Exactly
    }

    It 'reports an unsuccessful installation' {
        Mock -CommandName Invoke-WUNativeCommand -ModuleName PSWinUtil -MockWith {
            throw 'winget.exe failed with exit code 7. Package manager output'
        }

        { Install-WUAndroidStudio } | Should -Throw '*exit code 7*Package manager output*'
    }
}
