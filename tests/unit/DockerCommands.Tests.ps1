BeforeAll {
    Import-Module (Join-Path -Path $PSScriptRoot -ChildPath '../../output/PSWinUtil/PSWinUtil.psd1') -Force
}

Describe 'Docker commands' {
    BeforeEach {
        Mock Invoke-WUNativeCommand -ModuleName PSWinUtil {
            [PSWinUtil.NativeCommandResult]::new($true, 0, '', '')
        }
    }

    It 'includes stopped containers only on request' {
        Get-WUDockerContainer -All
        Should -Invoke Invoke-WUNativeCommand -ModuleName PSWinUtil -Times 1 -Exactly -ParameterFilter {
            $Command -eq 'docker.exe' -and $CaptureOutput -and $ArgumentList -contains '--all'
        }
    }

    It 'removes one named container without requesting force' {
        Remove-WUDockerContainer -Container 'example' -Confirm:$false
        Should -Invoke Invoke-WUNativeCommand -ModuleName PSWinUtil -Times 1 -Exactly -ParameterFilter {
            ($ArgumentList -join ' ') -eq 'container rm -- example'
        }
    }

    It 'does not remove anything when the target list is empty' {
        Remove-WUDockerContainer -All -Confirm:$false
        Should -Invoke Invoke-WUNativeCommand -ModuleName PSWinUtil -Times 1 -Exactly
        Should -Invoke Invoke-WUNativeCommand -ModuleName PSWinUtil -Times 1 -Exactly -ParameterFilter {
            ($ArgumentList -join ' ') -eq 'container ls --all --quiet'
        }
    }

    It 'skips destructive calls under WhatIf' {
        Remove-WUDockerVolume -Name 'example' -WhatIf
        Should -Invoke Invoke-WUNativeCommand -ModuleName PSWinUtil -Times 0 -Exactly
    }
}
