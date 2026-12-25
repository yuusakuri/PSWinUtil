BeforeAll {
    . (Join-Path -Path $PSScriptRoot -ChildPath '../UnitTestBootstrap.ps1')
}

Describe 'Install-WUWaifu2xExtensionGui' {
    BeforeEach {
        $script:Destination = Join-Path -Path $TestDrive -ChildPath ([guid]::NewGuid().ToString())
        Mock -CommandName Get-SystemArchitecture -ModuleName PSWinUtil -MockWith {
            [System.Runtime.InteropServices.Architecture]::X64
        }
        Mock -CommandName Assert-WUCommand -ModuleName PSWinUtil -MockWith {}
        Mock -CommandName Invoke-RestMethod -ModuleName PSWinUtil -MockWith {
            @{
                tag_name = 'v3.2.1'
                assets = @(
                    [pscustomobject]@{ Name = 'Update-W2xEX-v3.2.1-FROM-v3.2.0.7z'; digest = 'sha256:' + ('a' * 64) }
                    [pscustomobject]@{ Name = 'Waifu2x-Extension-GUI-v3.2.1-Win64.7z'; digest = 'sha256:' + ('b' * 64) }
                )
            }
        }
        Mock -CommandName Invoke-WUHttpFileDownload -ModuleName PSWinUtil -MockWith {
            [System.IO.Directory]::CreateDirectory((Split-Path -Path $Path -Parent)) | Out-Null
            [System.IO.File]::WriteAllText($Path, 'archive')
        }
        Mock -CommandName Get-FileHash -ModuleName PSWinUtil -MockWith {
            [pscustomobject]@{ Hash = 'b' * 64 }
        }
        Mock -CommandName Invoke-WUNativeCommand -ModuleName PSWinUtil -MockWith {
            $packagePath = Join-Path -Path $ArgumentList[3] -ChildPath 'waifu2x-extension-gui'
            [System.IO.Directory]::CreateDirectory($packagePath) | Out-Null
            [System.IO.File]::WriteAllText((Join-Path -Path $packagePath -ChildPath 'Waifu2x-Extension-GUI.exe'), 'executable')
        }
    }

    It 'installs the full package and reuses the same release' {
        $firstPath = Install-WUWaifu2xExtensionGui -Destination $script:Destination
        $secondPath = Install-WUWaifu2xExtensionGui -Destination $script:Destination

        $firstPath | Should -Be (Join-Path -Path $script:Destination -ChildPath 'v3.2.1\Waifu2x-Extension-GUI.exe')
        $firstPath | Should -Exist
        $secondPath | Should -Be $firstPath
        Should -Invoke -CommandName Invoke-WUHttpFileDownload -ModuleName PSWinUtil -Exactly -Times 1 -ParameterFilter {
            "$Uri" -like '*/v3.2.1/Waifu2x-Extension-GUI-v3.2.1-Win64.7z'
        }
        Should -Invoke -CommandName Invoke-WUNativeCommand -ModuleName PSWinUtil -Exactly -Times 1 -ParameterFilter {
            $PesterBoundParameters.ContainsKey('Confirm') -and -not $Confirm -and $PesterBoundParameters.ContainsKey('WhatIf') -and -not $WhatIf
        }
    }

    It 'removes a corrupt download without publishing an installation' {
        Mock -CommandName Get-FileHash -ModuleName PSWinUtil -MockWith { [pscustomobject]@{ Hash = 'invalid' } }

        { Install-WUWaifu2xExtensionGui -Destination $script:Destination } | Should -Throw '*expected SHA-256 digest*'

        @(Get-ChildItem -LiteralPath $script:Destination -Force) | Should -HaveCount 0
        Should -Invoke -CommandName Invoke-WUNativeCommand -ModuleName PSWinUtil -Exactly -Times 0
    }

    It 'does not contact GitHub when previewing the installation' {
        Install-WUWaifu2xExtensionGui -Destination $script:Destination -WhatIf

        Should -Invoke -CommandName Invoke-RestMethod -ModuleName PSWinUtil -Exactly -Times 0
    }
}
