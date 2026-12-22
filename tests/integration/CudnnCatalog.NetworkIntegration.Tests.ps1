BeforeAll {
    . (Join-Path -Path $PSScriptRoot -ChildPath '../UnitTestBootstrap.ps1')
}

Describe 'NVIDIA cuDNN publisher manifests' -Tag Network, Online {
    It 'selects the CUDA <CudaMajor> Windows package in release <Version>' -ForEach @(
        @{ Version = '8.9.7.29'; CudaMajor = 12 }
        @{ Version = '9.29.0'; CudaMajor = 13 }
    ) {
        Mock Invoke-WUHttpFileDownload -ModuleName PSWinUtil {
            throw 'Reached the validated NVIDIA download.'
        }

        {
            Install-WUCudnn -Version $Version -CudaMajorVersion $CudaMajor -Destination $TestDrive -SkipPathUpdate -Confirm:$false
        } | Should -Throw '*Reached the validated NVIDIA download*'
        Should -Invoke Invoke-WUHttpFileDownload -ModuleName PSWinUtil -Times 1 -Exactly -ParameterFilter {
            $Uri.Host -eq 'developer.download.nvidia.com' -and
            $Uri.AbsolutePath -like "*/windows-x86_64/*_cuda$CudaMajor-archive.zip"
        }
    }

    It 'rejects a requested CUDA variant not present in a flat manifest' {
        Mock Invoke-WUHttpFileDownload -ModuleName PSWinUtil {}
        {
            Install-WUCudnn -Version 8.9.7.29 -CudaMajorVersion 13 -Destination $TestDrive -SkipPathUpdate -Confirm:$false
        } | Should -Throw '*Windows cuDNN package for CUDA 13 was not found*'
        Should -Invoke Invoke-WUHttpFileDownload -ModuleName PSWinUtil -Times 0 -Exactly
    }
}
