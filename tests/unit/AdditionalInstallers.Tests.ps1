BeforeAll {
    Import-Module (Join-Path -Path $PSScriptRoot -ChildPath '../../output/PSWinUtil/PSWinUtil.psd1') -Force
}

Describe 'Additional Windows installation commands' {
    It 'selects the requested .NET SDK package' {
        Mock Install-WUWingetPackage -ModuleName PSWinUtil {}
        Install-WUDotNetSdk -MajorVersion 10 -Version '10.0.100'
        Should -Invoke Install-WUWingetPackage -ModuleName PSWinUtil -Times 1 -Exactly -ParameterFilter {
            $Id -eq 'Microsoft.DotNet.SDK.10' -and $Version -eq '10.0.100'
        }
    }

    It 'does not download a QMK installer under WhatIf' {
        Mock Save-WUGitHubReleaseAsset -ModuleName PSWinUtil {}
        Install-WUQmkCli -WhatIf
        Should -Invoke Save-WUGitHubReleaseAsset -ModuleName PSWinUtil -Times 0 -Exactly
    }

    It 'uses the requested Python executable and skips PATH modification on request' {
        Mock Invoke-WUNativeCommand -ModuleName PSWinUtil {}
        Install-WUPipx -Python 'python.exe' -SkipPathUpdate
        Should -Invoke Invoke-WUNativeCommand -ModuleName PSWinUtil -Times 1 -Exactly -ParameterFilter {
            $Command -eq 'python.exe' -and ($ArgumentList -join ' ') -eq '-m pip install --user --upgrade pipx'
        }
    }

    It 'defaults to the .NET 8 SDK package' {
        Mock Install-WUWingetPackage -ModuleName PSWinUtil {}
        Install-WUDotNetSdk
        Should -Invoke Install-WUWingetPackage -ModuleName PSWinUtil -Times 1 -Exactly -ParameterFilter {
            $Id -eq 'Microsoft.DotNet.SDK.8' -and -not $Version
        }
    }
}
