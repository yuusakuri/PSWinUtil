BeforeAll {
    . (Join-Path -Path $PSScriptRoot -ChildPath '../TestBootstrap.ps1')
}

# These installers build their own setup command line or download their own files, so fakes stand in for winget, the
# Office Deployment Tool, Windows capabilities, and downloads, and record what would be installed.
Describe 'Visual Studio installers' {
    BeforeEach {
        $script:WingetCalls = [Collections.Generic.List[string[]]]::new()
        Mock Invoke-WUNativeCommand -ModuleName PSWinUtil -ParameterFilter { $Command -eq 'winget.exe' } {
            $script:WingetCalls.Add([string[]]$ArgumentList)
        }
        $script:Config = Join-Path -Path $TestDrive -ChildPath 'team setup.vsconfig'
        [IO.File]::WriteAllText($script:Config, '{"version":"1.0","components":[]}')
    }

    It 'passes the selected workloads and configuration to the <Edition> setup' -ForEach @(
        @{ Edition = 'Community'; Command = 'Install-WUVisualStudioCommunity'; PackageId = 'Microsoft.VisualStudio.2022.Community' }
        @{ Edition = 'Build Tools'; Command = 'Install-WUVisualStudioBuildTools'; PackageId = 'Microsoft.VisualStudio.2022.BuildTools' }
    ) {
        & $Command -Workload 'Microsoft.VisualStudio.Workload.NativeDesktop', 'Microsoft.VisualStudio.Workload.ManagedDesktop' -ConfigurationPath $script:Config

        $script:WingetCalls | Should -HaveCount 1
        $arguments = $script:WingetCalls[0]
        $arguments[$arguments.IndexOf('--id') + 1] | Should -BeExactly $PackageId
        $override = $arguments[$arguments.IndexOf('--override') + 1]
        # The Visual Studio installer reads this as one command line, so the path with a space stays quoted.
        $override | Should -BeExactly ('--wait --passive --norestart --add Microsoft.VisualStudio.Workload.NativeDesktop --add Microsoft.VisualStudio.Workload.ManagedDesktop --config "{0}"' -f $script:Config)
    }

    It 'refuses a configuration file that is not a .vsconfig file and a workload that looks like an option' {
        $json = Join-Path -Path $TestDrive -ChildPath 'setup.json'
        [IO.File]::WriteAllText($json, '{}')

        { Install-WUVisualStudioCommunity -ConfigurationPath $json } | Should -Throw '*.vsconfig*'
        { Install-WUVisualStudioBuildTools -Workload '--quiet' } | Should -Throw
        $script:WingetCalls | Should -HaveCount 0
    }

    It 'installs nothing with WhatIf' {
        Install-WUVisualStudioCommunity -Workload 'Microsoft.VisualStudio.Workload.NativeDesktop' -WhatIf
        Install-WUVisualStudioBuildTools -WhatIf

        $script:WingetCalls | Should -HaveCount 0
    }
}

Describe 'Install-WUMicrosoftOffice' {
    BeforeEach {
        $script:Configured = [Collections.Generic.List[string]]::new()
        $script:WingetPackages = [Collections.Generic.List[string]]::new()
        $script:Setup = Join-Path -Path $TestDrive -ChildPath 'odt/setup.exe'
        New-Item -Path (Split-Path -Path $script:Setup -Parent) -ItemType Directory -Force | Out-Null
        [IO.File]::WriteAllText($script:Setup, 'setup')
        $script:Configuration = Join-Path -Path $TestDrive -ChildPath 'office config.xml'
        [IO.File]::WriteAllText($script:Configuration, '<Configuration />')
        Mock Invoke-WUNativeCommand -ModuleName PSWinUtil -ParameterFilter { $Command -like '*setup.exe' } {
            $script:Configured.Add("$Command|$($ArgumentList -join '|')")
        }
        Mock Install-WUWingetPackage -ModuleName PSWinUtil { $script:WingetPackages.Add($Id) }
    }

    It 'runs the given Office Deployment Tool with the configuration' {
        Install-WUMicrosoftOffice -ConfigurationPath $script:Configuration -SetupPath $script:Setup

        $script:Configured | Should -Be @("$($script:Setup)|/configure|$($script:Configuration)")
        $script:WingetPackages | Should -HaveCount 0
    }

    It 'installs the Office Deployment Tool first when no setup path is given' {
        $savedProgramFiles = $env:ProgramFiles
        $savedProgramW6432 = $env:ProgramW6432
        try {
            $env:ProgramFiles = Join-Path -Path $TestDrive -ChildPath 'Program Files'
            $env:ProgramW6432 = $env:ProgramFiles
            $installed = Join-Path -Path $env:ProgramFiles -ChildPath 'OfficeDeploymentTool\setup.exe'
            New-Item -Path (Split-Path -Path $installed -Parent) -ItemType Directory -Force | Out-Null
            [IO.File]::WriteAllText($installed, 'setup')

            Install-WUMicrosoftOffice -ConfigurationPath $script:Configuration
        } finally {
            $env:ProgramFiles = $savedProgramFiles
            $env:ProgramW6432 = $savedProgramW6432
        }

        $script:WingetPackages | Should -Be @('Microsoft.OfficeDeploymentTool')
        $script:Configured | Should -Be @("$installed|/configure|$($script:Configuration)")
    }

    It 'refuses a configuration that is not an XML file' {
        $text = Join-Path -Path $TestDrive -ChildPath 'config.txt'
        [IO.File]::WriteAllText($text, 'x')

        { Install-WUMicrosoftOffice -ConfigurationPath $text -SetupPath $script:Setup } | Should -Throw '*XML configuration*'
        $script:Configured | Should -HaveCount 0
    }

    It 'installs nothing with WhatIf' {
        Install-WUMicrosoftOffice -ConfigurationPath $script:Configuration -WhatIf

        $script:Configured.Count + $script:WingetPackages.Count | Should -Be 0
    }
}

Describe 'Install-WUOpenSshServer' {
    BeforeEach {
        $script:Capability = 'NotPresent'
        $script:Service = @{ StartupType = 'Manual'; Status = 'Stopped' }
        $script:CapabilityAdds = 0
        Mock Get-WindowsCapability -ModuleName PSWinUtil { [pscustomobject]@{ Name = $Name; State = $script:Capability } }
        Mock Add-WindowsCapability -ModuleName PSWinUtil { $script:Capability = 'Installed'; $script:CapabilityAdds++ }
        Mock Set-Service -ModuleName PSWinUtil { $script:Service.StartupType = [string]$StartupType }
        Mock Start-Service -ModuleName PSWinUtil { $script:Service.Status = 'Running' }
    }

    It 'adds the capability and, on request, starts the service automatically' {
        Install-WUOpenSshServer -StartService

        $script:Capability | Should -Be 'Installed'
        $script:Service.StartupType | Should -Be 'Automatic'
        $script:Service.Status | Should -Be 'Running'
    }

    It 'does not add an installed capability again or touch the service without StartService' {
        $script:Capability = 'Installed'

        Install-WUOpenSshServer

        $script:CapabilityAdds | Should -Be 0
        $script:Service.Status | Should -Be 'Stopped'
    }

    It 'changes nothing with WhatIf' {
        Install-WUOpenSshServer -StartService -WhatIf

        $script:Capability | Should -Be 'NotPresent'
        $script:Service.Status | Should -Be 'Stopped'
    }
}

Describe 'Downloaded tool installers' {
    BeforeEach {
        $script:SavedLocalAppData = $env:LOCALAPPDATA
        $env:LOCALAPPDATA = Join-Path -Path $TestDrive -ChildPath "LocalAppData $([guid]::NewGuid())"
        $script:UserPath = [Collections.Generic.List[string]]::new()
        $script:StartupEntries = @{}
        Mock Assert-WUCommand -ModuleName PSWinUtil {}
        Mock Save-WUGitHubReleaseAsset -ModuleName PSWinUtil { [IO.File]::WriteAllText($LiteralPath, "asset from $Repository") }
        Mock Add-WUPathEnvironmentVariable -ModuleName PSWinUtil { $script:UserPath.AddRange([string[]]$Path) }
        Mock Register-WUStartupEntry -ModuleName PSWinUtil { $script:StartupEntries[$Name] = $FilePath }
    }

    AfterEach {
        $env:LOCALAPPDATA = $script:SavedLocalAppData
    }

    It 'installs PlantUML with a command wrapper on PATH' {
        Install-WUPlantUml

        $directory = Join-Path -Path $env:LOCALAPPDATA -ChildPath 'Programs\PlantUML'
        [IO.File]::ReadAllText((Join-Path -Path $directory -ChildPath 'plantuml.jar')) | Should -BeExactly 'asset from plantuml/plantuml'
        [IO.File]::ReadAllText((Join-Path -Path $directory -ChildPath 'plantuml.cmd')) | Should -BeLike '@java.exe -jar "%~dp0plantuml.jar" %*'
        $script:UserPath | Should -Be @($directory)
        @(Get-ChildItem -LiteralPath $directory -Filter 'plantuml-*.jar') | Should -HaveCount 0
    }

    It 'installs alt-ime-ahk only from an archive with the published checksum' {
        Mock Invoke-WUHttpFileDownload -ModuleName PSWinUtil { [IO.File]::WriteAllText($Path, 'tampered archive') }

        { Install-WUAltImeAhk } | Should -Throw '*SHA-256*'
        Join-Path -Path $env:LOCALAPPDATA -ChildPath 'Programs\alt-ime-ahk\alt-ime-ahk.exe' | Should -Not -Exist
        $script:StartupEntries.Count | Should -Be 0
    }

    It 'downloads nothing with WhatIf' {
        Mock Invoke-WUHttpFileDownload -ModuleName PSWinUtil { throw 'A file was downloaded.' }

        Install-WUPlantUml -WhatIf
        Install-WUAltImeAhk -WhatIf

        Join-Path -Path $env:LOCALAPPDATA -ChildPath 'Programs' | Should -Not -Exist
        $script:UserPath.Count + $script:StartupEntries.Count | Should -Be 0
    }
}

Describe 'Install-WUGitCredentialManager' {
    BeforeEach {
        $script:GcmVersionExitCode = 1
        $script:Ran = [Collections.Generic.List[string]]::new()
        Mock Test-WUCommand -ModuleName PSWinUtil { $true }
        Mock Install-WUGit -ModuleName PSWinUtil { $script:Ran.Add('git') }
        Mock Update-WUProcessEnvironment -ModuleName PSWinUtil {}
        Mock Invoke-WUNativeCommand -ModuleName PSWinUtil -ParameterFilter { $Command -eq 'git.exe' } {
            [PSWinUtil.NativeCommandResult]::new($true, $script:GcmVersionExitCode, '', '')
        }
        Mock Save-WUGitHubReleaseAsset -ModuleName PSWinUtil {
            $script:Ran.Add("download $NamePattern")
            [IO.File]::WriteAllText($LiteralPath, 'installer')
        }
        Mock Invoke-WUNativeCommand -ModuleName PSWinUtil -ParameterFilter { $Command -like '*gcm-*.exe' } {
            $script:Ran.Add("install $($ArgumentList -join ' ')")
        }
        $script:SavedArchitecture = $env:PROCESSOR_ARCHITECTURE
        $script:SavedArchitectureW6432 = $env:PROCESSOR_ARCHITEW6432
    }

    AfterEach {
        $env:PROCESSOR_ARCHITECTURE = $script:SavedArchitecture
        $env:PROCESSOR_ARCHITEW6432 = $script:SavedArchitectureW6432
    }

    It 'installs the <Variant> user installer silently on <Architecture>' -ForEach @(
        @{ Architecture = 'AMD64'; Variant = 'x64' }
        @{ Architecture = 'ARM64'; Variant = 'arm64' }
    ) {
        $env:PROCESSOR_ARCHITECTURE = $Architecture
        $env:PROCESSOR_ARCHITEW6432 = $null

        Install-WUGitCredentialManager

        $script:Ran | Should -Be @("download ^gcmuser-win-$Variant-\d[^/]*\.exe$", 'install /VERYSILENT /NORESTART')
    }

    It 'does nothing when Git Credential Manager already runs' {
        $script:GcmVersionExitCode = 0

        Install-WUGitCredentialManager

        $script:Ran | Should -HaveCount 0
    }

    It 'refuses an architecture without a package' {
        $env:PROCESSOR_ARCHITECTURE = 'x86'
        $env:PROCESSOR_ARCHITEW6432 = $null

        { Install-WUGitCredentialManager } | Should -Throw '*No Git Credential Manager package*'
        $script:Ran | Should -HaveCount 0
    }

    It 'installs nothing with WhatIf' {
        Install-WUGitCredentialManager -WhatIf

        $script:Ran | Should -HaveCount 0
    }
}
