BeforeAll {
    Import-Module (Join-Path -Path $PSScriptRoot -ChildPath '../../output/PSWinUtil/PSWinUtil.psd1') -Force
}

Describe 'Specialized Windows installers' {
    It 'selects the current LINE Desktop Store product' {
        Mock Invoke-WUNativeCommand -ModuleName PSWinUtil {}
        Install-WULine
        Should -Invoke Invoke-WUNativeCommand -ModuleName PSWinUtil -Times 1 -Exactly -ParameterFilter {
            $Command -eq 'winget.exe' -and $ArgumentList -contains 'XPFCC4CD725961' -and $ArgumentList -contains 'msstore'
        }
    }

    It 'skips the NVIDIA download under WhatIf' {
        Mock Invoke-RestMethod -ModuleName PSWinUtil {}
        Install-WUCudnn -Version '9.29.0' -CudaMajorVersion 13 -Destination $TestDrive -WhatIf
        Should -Invoke Invoke-RestMethod -ModuleName PSWinUtil -Times 0 -Exactly
    }
}
