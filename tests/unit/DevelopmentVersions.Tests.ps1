BeforeAll {
    Import-Module (Join-Path -Path $PSScriptRoot -ChildPath '../../output/PSWinUtil/PSWinUtil.psd1') -Force
}

Describe 'Development tool versions' {
    It 'returns the first stable version from WinGet' {
        Mock Invoke-WUNativeCommand -ModuleName PSWinUtil {
            $outputText = @('Version', '-------', '25.0.2.5', '25.0.1.9', 'Preview') -join [Environment]::NewLine
            [PSWinUtil.NativeCommandResult]::new($true, 0, $outputText, '')
        }
        Get-WUJdkVersion -Latest | Should -Be '25.0.2.5'
        @(Get-WUJdkVersion).Count | Should -Be 2
    }

    It 'filters Flutter releases to the requested architecture and channel' {
        Mock Invoke-RestMethod -ModuleName PSWinUtil {
            @{ releases = @(
                    @{ version = '3.51.0'; channel = 'beta'; dart_sdk_arch = 'arm64' }
                    @{ version = '3.50.1'; channel = 'stable'; dart_sdk_arch = 'arm64' }
                    @{ version = '3.49.1'; channel = 'stable'; dart_sdk_arch = 'x64' }
                )
            }
        }
        Get-WUFlutterSdkVersion -Architecture arm64 -Latest | Should -Be '3.50.1'
    }
}
