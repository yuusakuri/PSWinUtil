BeforeAll {
    . (Join-Path -Path $PSScriptRoot -ChildPath '../TestBootstrap.ps1')
}

Describe 'Machine and account queries' {
    It 'returns the computer name' {
        Get-WUHostName | Should -BeExactly ([Environment]::MachineName)
    }

    It 'returns only USB disks' {
        Mock Get-Disk -ModuleName PSWinUtil {
            [pscustomobject]@{ Number = 0; BusType = 'NVMe' }
            [pscustomobject]@{ Number = 1; BusType = 'USB' }
            [pscustomobject]@{ Number = 2; BusType = 'SATA' }
            [pscustomobject]@{ Number = 3; BusType = 'USB' }
        }

        @(Get-WUUsbDevice).Number | Should -Be @(1, 3)
    }

    It 'returns the stored Microsoft account names, or nothing without the key' {
        $script:IdentityKeyExists = $true
        Mock Test-Path -ModuleName PSWinUtil -ParameterFilter { $LiteralPath -like '*IdentityCRL\StoredIdentities' } { $script:IdentityKeyExists }
        Mock Get-ChildItem -ModuleName PSWinUtil -ParameterFilter { $LiteralPath -like '*IdentityCRL\StoredIdentities' } {
            [pscustomobject]@{ PSChildName = 'person@example.com' }
            [pscustomobject]@{ PSChildName = 'work@example.com' }
        }

        @(Get-WUMicrosoftAccount) | Should -Be @('person@example.com', 'work@example.com')
        $script:IdentityKeyExists = $false
        Get-WUMicrosoftAccount | Should -BeNullOrEmpty
    }

    It 'returns the JFrog CLI configuration text' {
        Mock Invoke-WUNativeCommand -ModuleName PSWinUtil -ParameterFilter { $Command -eq 'jf.exe' } {
            if (($ArgumentList -join ' ') -eq 'config show') { [PSWinUtil.NativeCommandResult]::new($true, 0, "Server ID: example`n", '') }
        }

        Get-WUJfrogConfig | Should -BeExactly "Server ID: example`n"
    }

    It 'returns <Tool> versions from its WinGet package, or the newest one with Latest' -ForEach @(
        @{ Tool = 'Go'; Command = 'Get-WUGoVersion'; PackageId = 'GoLang.Go' }
        @{ Tool = 'Node.js'; Command = 'Get-WUNodeJsVersion'; PackageId = 'OpenJS.NodeJS.LTS' }
    ) {
        # A fake WinGet catalog that knows two versions of each package.
        Mock Get-WUWingetVersion -ModuleName PSWinUtil {
            $versions = @("$Id 2.0", "$Id 1.0")
            if ($Latest) { $versions[0] } else { $versions }
        }

        @(& $Command) | Should -Be @("$PackageId 2.0", "$PackageId 1.0")
        & $Command -Latest | Should -BeExactly "$PackageId 2.0"
        & $Command -PackageId 'Example.Other' -Latest | Should -BeExactly 'Example.Other 2.0'
    }
}

Describe 'Android SDK directory and components' {
    BeforeEach {
        $script:Saved = @{ ANDROID_HOME = $env:ANDROID_HOME; ANDROID_SDK_ROOT = $env:ANDROID_SDK_ROOT; LOCALAPPDATA = $env:LOCALAPPDATA }
        $env:ANDROID_HOME = Join-Path -Path $TestDrive -ChildPath "sdk $([guid]::NewGuid())"
        $env:ANDROID_SDK_ROOT = $null
        $script:Installed = [Collections.Generic.List[string]]::new()
        Mock Invoke-WUNativeCommand -ModuleName PSWinUtil -ParameterFilter { $Command -eq 'android.exe' } {
            $entry = $ArgumentList[3]
            if ($ArgumentList -contains '--force') { $entry += ' (forced)' }
            $script:Installed.Add($entry)
        }

        function Write-TestSdkFile {
            param([string]$RelativePath)

            $path = Join-Path -Path $env:ANDROID_HOME -ChildPath $RelativePath
            New-Item -Path (Split-Path -Path $path -Parent) -ItemType Directory -Force | Out-Null
            [IO.File]::WriteAllText($path, 'installed')
        }
    }

    AfterEach {
        foreach ($name in $script:Saved.Keys) { Set-Item -Path "Env:$name" -Value $script:Saved[$name] }
    }

    It 'uses <Source> as the SDK directory' -ForEach @(
        @{ Source = 'ANDROID_HOME'; SdkHome = 'C:\Sdk\Home'; Root = 'C:\Sdk\Root'; Expected = 'C:\Sdk\Home' }
        @{ Source = 'ANDROID_SDK_ROOT'; SdkHome = $null; Root = 'C:\Sdk\Root'; Expected = 'C:\Sdk\Root' }
        @{ Source = 'the standard location'; SdkHome = $null; Root = $null; Expected = 'C:\Users\Example\AppData\Local\Android\Sdk' }
    ) {
        $env:ANDROID_HOME = $SdkHome
        $env:ANDROID_SDK_ROOT = $Root
        $env:LOCALAPPDATA = 'C:\Users\Example\AppData\Local'

        (Get-WUAndroidSdkDirectory).FullName | Should -Be $Expected
    }

    It 'installs <Package> only when <Marker> is missing' -ForEach @(
        @{ Command = 'Install-WUAndroidBuildTool'; Parameters = @{ Version = '36.0.0' }; Marker = 'build-tools\36.0.0\aapt2.exe'; Package = 'build-tools/36.0.0' }
        @{ Command = 'Install-WUAndroidCommandLineTool'; Parameters = @{}; Marker = 'cmdline-tools\latest\bin\sdkmanager.bat'; Package = 'cmdline-tools/latest' }
        @{ Command = 'Install-WUAndroidCommandLineTool'; Parameters = @{ Version = '19.0' }; Marker = 'cmdline-tools\19.0\bin\sdkmanager.bat'; Package = 'cmdline-tools/19.0' }
        @{ Command = 'Install-WUAndroidPlatformTool'; Parameters = @{}; Marker = 'platform-tools\adb.exe'; Package = 'platform-tools' }
    ) {
        & $Command @Parameters -WhatIf
        $script:Installed | Should -HaveCount 0

        & $Command @Parameters
        $script:Installed | Should -Be @($Package)

        Write-TestSdkFile -RelativePath $Marker
        & $Command @Parameters
        $script:Installed | Should -HaveCount 1
    }

    It 'reinstalls a requested Platform Tools version even when adb is present' {
        Write-TestSdkFile -RelativePath 'platform-tools\adb.exe'

        Install-WUAndroidPlatformTool -Version '36.0.2'

        $script:Installed | Should -Be @('platform-tools@36.0.2 (forced)')
    }

    It 'rejects a version that is not <Expected>' -ForEach @(
        @{ Command = 'Install-WUAndroidBuildTool'; Version = '36'; Expected = 'major.minor.patch' }
        @{ Command = 'Install-WUAndroidCommandLineTool'; Version = '19.0.1'; Expected = 'latest or major.minor' }
        @{ Command = 'Install-WUAndroidPlatformTool'; Version = 'latest'; Expected = 'major.minor.patch' }
    ) {
        { & $Command -Version $Version } | Should -Throw
        $script:Installed | Should -HaveCount 0
    }
}

Describe 'Android log and Git Credential Manager commands' {
    It 'streams the log of the selected device' {
        $script:Streams = [Collections.Generic.List[string]]::new()
        Mock Invoke-WUAdbCommand -ModuleName PSWinUtil { $script:Streams.Add("$Serial $($ArgumentList -join ' ')") }

        Watch-WUAndroidLog -Serial 'emulator-5554'

        $script:Streams | Should -Be @('emulator-5554 logcat')
    }

    It 'configures Git Credential Manager, and does nothing with WhatIf' {
        $script:Configured = 0
        Mock Invoke-WUNativeCommand -ModuleName PSWinUtil -ParameterFilter { $Command -eq 'git' -and $ArgumentList -contains 'credential-manager' } {
            if ($ArgumentList[-1] -eq 'configure') { $script:Configured++ }
        }

        Invoke-WUGitCredentialManagerConfigure -WhatIf
        $script:Configured | Should -Be 0

        Invoke-WUGitCredentialManagerConfigure
        $script:Configured | Should -Be 1
    }
}
