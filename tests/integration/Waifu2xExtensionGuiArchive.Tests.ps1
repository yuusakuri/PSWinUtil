BeforeAll {
    . (Join-Path -Path $PSScriptRoot -ChildPath '../UnitTestBootstrap.ps1')
}

Describe 'Waifu2x-Extension-GUI portable archive extraction' {
    BeforeEach {
        $script:Destination = Join-Path -Path $TestDrive -ChildPath 'installed'
    }

    It 'verifies and extracts an archive with the real native command' {
        $fixture = Join-Path -Path $TestDrive -ChildPath 'archive source'
        $package = Join-Path -Path $fixture -ChildPath 'waifu2x-extension-gui'
        $script:ArchiveFixture = Join-Path -Path $TestDrive -ChildPath 'package.tar'
        New-Item -Path $package -ItemType Directory -Force | Out-Null
        [IO.File]::WriteAllText((Join-Path $package 'Waifu2x-Extension-GUI.exe'), 'fixture executable')
        $result = Invoke-WUNativeCommand -Command 'tar.exe' -ArgumentList @(
            '-cf', $script:ArchiveFixture, '-C', $fixture, 'waifu2x-extension-gui'
        ) -CaptureOutput -ErrorAction Stop
        $result.Succeeded | Should -BeTrue
        $script:ArchiveHash = (Get-FileHash -LiteralPath $script:ArchiveFixture -Algorithm SHA256).Hash
        Mock -CommandName Invoke-RestMethod -ModuleName PSWinUtil -MockWith {
            @{
                tag_name = 'v3.2.1'
                assets = @(
                    [pscustomobject]@{
                        Name = 'Waifu2x-Extension-GUI-v3.2.1-Win64.7z'
                        digest = 'sha256:' + $script:ArchiveHash
                    }
                )
            }
        }
        Mock -CommandName Invoke-WUHttpFileDownload -ModuleName PSWinUtil -MockWith {
            [IO.Directory]::CreateDirectory((Split-Path -Path $Path -Parent)) | Out-Null
            [IO.File]::Copy($script:ArchiveFixture, $Path)
        }
        $path = Install-WUWaifu2xExtensionGui -Destination $script:Destination -Confirm:$false

        [IO.File]::ReadAllText($path) | Should -Be 'fixture executable'
        @(Get-ChildItem -LiteralPath $script:Destination).Name | Should -Be 'v3.2.1'
    }
}
