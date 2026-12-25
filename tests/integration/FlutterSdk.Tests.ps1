BeforeAll {
    . (Join-Path -Path $PSScriptRoot -ChildPath '../TestBootstrap.ps1')

    $script:Module = Get-Module -Name 'PSWinUtil' -ErrorAction Stop

    Add-Type -AssemblyName 'System.IO.Compression.FileSystem' -ErrorAction Stop

    $powerShellExecutableName = 'pwsh'
    if ($PSVersionTable.PSEdition -eq 'Desktop') {
        $powerShellExecutableName = 'powershell.exe'
    }
    $script:PowerShellExecutable = Join-Path -Path $PSHOME -ChildPath $powerShellExecutableName
}

Describe 'Get-WUFlutterSdkUrl' {
    BeforeEach {
        $script:ReleaseIndex = @'
{
  "base_url": "https://storage.example.test/flutter/releases",
  "current_release": {
    "stable": "stable-current",
    "beta": "beta-current"
  },
  "releases": [
    {
      "hash": "stable-current",
      "channel": "stable",
      "version": "3.47.1",
      "dart_sdk_arch": "x64",
      "archive": "stable/windows/flutter_windows_3.47.1-stable.zip",
      "sha256": "1111111111111111111111111111111111111111111111111111111111111111"
    },
    {
      "hash": "beta-current",
      "channel": "beta",
      "version": "3.47.1",
      "dart_sdk_arch": "x64",
      "archive": "beta/windows/flutter_windows_3.47.1-beta.zip",
      "sha256": "2222222222222222222222222222222222222222222222222222222222222222"
    },
    {
      "hash": "beta-arm64",
      "channel": "beta",
      "version": "3.48.0-0.1.pre",
      "arch": "arm64",
      "archive": "beta/windows/flutter_windows_3.48.0-0.1.pre-beta-arm64.zip",
      "sha256": "3333333333333333333333333333333333333333333333333333333333333333"
    },
    {
      "hash": "legacy-stable",
      "channel": "stable",
      "version": "2.0.0",
      "archive": "stable/windows/flutter_windows_2.0.0-stable.zip",
      "sha256": "4444444444444444444444444444444444444444444444444444444444444444"
    }
  ]
}
'@
        Mock -CommandName Invoke-WebRequest -ModuleName PSWinUtil -MockWith {
            [pscustomobject]@{ Content = $script:ReleaseIndex }
        }
    }

    It 'returns the current release for the selected channel and architecture' {
        Get-WUFlutterSdkUrl -Channel 'stable' -Architecture 'x64' |
            Should -Be 'https://storage.example.test/flutter/releases/stable/windows/flutter_windows_3.47.1-stable.zip'
    }

    It 'applies the channel when selecting a specific version' {
        Get-WUFlutterSdkUrl -Version '3.47.1' -Channel 'beta' -Architecture 'x64' |
            Should -Be 'https://storage.example.test/flutter/releases/beta/windows/flutter_windows_3.47.1-beta.zip'
    }

    It 'uses the newest matching architecture when the current hash has another architecture' {
        Get-WUFlutterSdkUrl -Channel 'beta' -Architecture 'arm64' |
            Should -Be 'https://storage.example.test/flutter/releases/beta/windows/flutter_windows_3.48.0-0.1.pre-beta-arm64.zip'
    }

    It 'treats a legacy release without architecture metadata as x64' {
        Get-WUFlutterSdkUrl -Version '2.0.0' -Architecture 'x64' |
            Should -Be 'https://storage.example.test/flutter/releases/stable/windows/flutter_windows_2.0.0-stable.zip'
    }

    It 'does not return another architecture when the requested architecture is unavailable' {
        {
            Get-WUFlutterSdkUrl -Version '3.47.1' -Architecture 'arm64'
        } | Should -Throw "*architecture 'arm64'*"
    }

    It 'rejects a channel that has no supported Windows release archive' -ForEach @(
        @{ Channel = 'dev' }
        @{ Channel = 'master' }
    ) {
        { Get-WUFlutterSdkUrl -Channel $Channel } | Should -Throw
    }

    It 'reports an HTTP request failure' {
        Mock -CommandName Invoke-WebRequest -ModuleName PSWinUtil -MockWith {
            throw 'network failure'
        }

        { Get-WUFlutterSdkUrl } | Should -Throw '*network failure*'
    }

    It 'reports a missing archive path' {
        $script:ReleaseIndex = $script:ReleaseIndex.Replace(
            'stable/windows/flutter_windows_3.47.1-stable.zip',
            ''
        )

        { Get-WUFlutterSdkUrl } | Should -Throw '*archive path*'
    }
}

# Install-WUFlutterSdk downloads the SDK before this check, so the check is tested directly against a local archive.
Describe 'Assert-WUFlutterSdkInstallation' {
    BeforeEach {
        $script:CommandDirectory = Join-Path -Path $TestDrive -ChildPath 'FlutterCommands'
        $script:OriginalPath = $env:PATH
        New-Item -Path $script:CommandDirectory -ItemType Directory -Force | Out-Null
        Set-Content -Path (Join-Path -Path $script:CommandDirectory -ChildPath 'flutter.bat') -Value @('@echo off', 'if "%1"=="doctor" echo doctor-output', 'if "%1"=="--version" echo command-output', 'exit /b 0') -Encoding ascii
        Set-Content -Path (Join-Path -Path $script:CommandDirectory -ChildPath 'dart.bat') -Value @('@echo off', 'echo dart-output', 'exit /b 0') -Encoding ascii
        $env:PATH = "$($script:CommandDirectory);$($script:OriginalPath)"
    }

    AfterEach {
        $env:PATH = $script:OriginalPath
    }

    It 'displays command output and accepts a zero exit code' {
        $modulePath = (Join-Path -Path (Split-Path -Path $script:Module.Path -Parent) -ChildPath 'PSWinUtil.psd1').Replace("'", "''")
        $command = "Import-Module -Name '$modulePath'; & (Get-Module PSWinUtil) { Assert-WUFlutterSdkInstallation }"
        $output = @(& $script:PowerShellExecutable -NoProfile -Command $command)

        $LASTEXITCODE | Should -Be 0
        $output | Should -Contain 'command-output'
    }

    It 'reports a nonzero exit code' {
        Set-Content -Path (Join-Path -Path $script:CommandDirectory -ChildPath 'flutter.bat') -Value @('@echo off', 'exit /b 7') -Encoding ascii
        {
            & $script:Module {
                Assert-WUFlutterSdkInstallation
            }
        } | Should -Throw '*"exit_code":7*'
    }

    It 'can display a report without using its exit code as a success condition' {
        Set-Content -Path (Join-Path -Path $script:CommandDirectory -ChildPath 'flutter.bat') -Value @('@echo off', 'if "%1"=="doctor" (echo report-output & exit /b 9)', 'echo version-output', 'exit /b 0') -Encoding ascii
        Set-Content -Path (Join-Path -Path $script:CommandDirectory -ChildPath 'dart.bat') -Value @('@echo off', 'exit /b 0') -Encoding ascii
        {
            & $script:Module {
                Assert-WUFlutterSdkInstallation
            }
        } | Should -Not -Throw
    }
}

Describe 'Install-WUFlutterSdk' {
    BeforeEach {
        $script:DestinationPath = Join-Path -Path $TestDrive -ChildPath 'develop'
        $script:PackagePath = Join-Path -Path $TestDrive -ChildPath 'flutter-package.zip'
        $script:OriginalPath = $env:PATH
        $script:UserPath = Join-Path -Path $TestDrive -ChildPath 'other tools'
        $script:DownloadedArchives = @()
        $packageSource = Join-Path -Path $TestDrive -ChildPath 'FlutterPackageSource'
        Remove-Item -LiteralPath $script:DestinationPath -Recurse -Force -ErrorAction Ignore
        Remove-Item -LiteralPath $script:PackagePath -Force -ErrorAction Ignore
        Remove-Item -LiteralPath $packageSource -Recurse -Force -ErrorAction Ignore
        $flutterBin = Join-Path -Path $packageSource -ChildPath 'flutter\bin'
        New-Item -Path $flutterBin -ItemType Directory -Force | Out-Null
        [IO.File]::WriteAllText(
            (Join-Path -Path $flutterBin -ChildPath 'flutter.bat'),
            "@echo off`nif `"%1`"==`"--version`" echo Flutter 3.47.1`nif `"%1`"==`"doctor`" echo doctor-output`nexit /b 0"
        )
        [IO.File]::WriteAllText(
            (Join-Path -Path $flutterBin -ChildPath 'dart.bat'),
            "@echo off`necho Dart version`nexit /b 0"
        )
        [IO.Compression.ZipFile]::CreateFromDirectory($packageSource, $script:PackagePath)

        Mock -CommandName Invoke-WebRequest -ModuleName PSWinUtil -MockWith {
            $content = @'
{
  "base_url": "https://storage.example.test",
  "current_release": { "stable": "current" },
  "releases": [{
    "hash": "current", "channel": "stable", "version": "3.47.1",
    "arch": "x64", "dart_sdk_arch": "x64",
    "archive": "flutter_windows_3.47.1-stable.zip",
    "sha256": "1111111111111111111111111111111111111111111111111111111111111111"
  }]
}
'@
            [pscustomobject]@{ Content = $content }
        }
        Mock -CommandName Invoke-WUHttpFileDownload -ModuleName PSWinUtil -MockWith {
            $script:DownloadedArchives += $Uri.AbsoluteUri
            if (-not (Test-Path -LiteralPath $script:DestinationPath -PathType Container)) {
                throw 'The destination directory must exist before the download starts.'
            }
            Copy-Item -LiteralPath $script:PackagePath -Destination $Path
            $Path
        }
        Mock -CommandName Add-WUPathEnvironmentVariable -ModuleName PSWinUtil -MockWith {
            if ($Scope -ne 'User') {
                throw 'The installation must configure the user environment.'
            }
            if ($Prepend) {
                $script:UserPath = "$Path;$($script:UserPath)"
            } else {
                $script:UserPath += ";$Path"
            }
        }
        Mock -CommandName Update-WUProcessEnvironment -ModuleName PSWinUtil -MockWith {
            $env:PATH = "$($script:UserPath);$($script:OriginalPath)"
        }
    }

    AfterEach {
        $env:PATH = $script:OriginalPath
    }

    It 'does not start the operation with WhatIf' {
        Install-WUFlutterSdk -DestinationPath $script:DestinationPath -WhatIf

        Test-Path -LiteralPath $script:DestinationPath | Should -BeFalse
        $script:DownloadedArchives | Should -HaveCount 0
        $env:PATH | Should -Be $script:OriginalPath
        $script:UserPath | Should -Be (Join-Path -Path $TestDrive -ChildPath 'other tools')
    }

    It 'does not create the default installation when previewing it' {
        $originalUserProfile = $env:USERPROFILE
        $env:USERPROFILE = $TestDrive
        try {
            Install-WUFlutterSdk -WhatIf
        } finally {
            $env:USERPROFILE = $originalUserProfile
        }
        $expectedFlutterPath = Join-Path -Path $TestDrive -ChildPath 'flutter'

        Test-Path -LiteralPath $expectedFlutterPath | Should -BeFalse
    }

    It 'fails when the destination path is an existing file' {
        [IO.File]::WriteAllText($script:DestinationPath, 'file')

        {
            Install-WUFlutterSdk -DestinationPath $script:DestinationPath
        } | Should -Throw
    }

    It 'fails when the Flutter path is an existing file' {
        New-Item -Path $script:DestinationPath -ItemType Directory | Out-Null
        [IO.File]::WriteAllText(
            (Join-Path -Path $script:DestinationPath -ChildPath 'flutter'),
            'file'
        )

        {
            Install-WUFlutterSdk -DestinationPath $script:DestinationPath
        } | Should -Throw
    }

    It 'installs the package, configures the user PATH, refreshes the process, and runs the SDK commands' {
        $result = Install-WUFlutterSdk -Version '3.47.1' -DestinationPath $script:DestinationPath
        $flutterPath = Join-Path -Path $script:DestinationPath -ChildPath 'flutter'
        $flutterBinPath = Join-Path -Path $flutterPath -ChildPath 'bin'

        $result | Should -BeOfType ([System.IO.DirectoryInfo])
        $result.FullName | Should -Be ([IO.Path]::GetFullPath($flutterPath))
        Test-Path -LiteralPath (Join-Path -Path $flutterBinPath -ChildPath 'flutter.bat') -PathType Leaf |
            Should -BeTrue
        $script:DownloadedArchives | Should -Be @('https://storage.example.test/flutter_windows_3.47.1-stable.zip')
        ($script:UserPath.Split(';') | Select-Object -First 1) | Should -Be $flutterBinPath
        Test-WUCommand -Name 'flutter' | Should -BeTrue
        @(& flutter --version) | Should -Contain 'Flutter 3.47.1'
        $LASTEXITCODE | Should -Be 0
    }

    It 'replaces an existing installation after the SDK commands succeed' {
        $existingFlutterPath = Join-Path -Path $script:DestinationPath -ChildPath 'flutter'
        New-Item -Path $existingFlutterPath -ItemType Directory -Force | Out-Null
        [IO.File]::WriteAllText(
            (Join-Path -Path $existingFlutterPath -ChildPath 'old.txt'),
            'old'
        )

        Install-WUFlutterSdk -DestinationPath $script:DestinationPath

        Test-Path -LiteralPath (Join-Path -Path $existingFlutterPath -ChildPath 'old.txt') |
            Should -BeFalse
        Test-Path -LiteralPath (Join-Path -Path $existingFlutterPath -ChildPath 'bin\flutter.bat') |
            Should -BeTrue
        Get-ChildItem -LiteralPath $script:DestinationPath -Directory -Filter '.flutter-backup-*' |
            Should -HaveCount 0
    }

    It 'keeps the new installation when removing the old SDK backup fails' {
        $existingFlutterPath = Join-Path -Path $script:DestinationPath -ChildPath 'flutter'
        New-Item -Path $existingFlutterPath -ItemType Directory -Force | Out-Null
        [IO.File]::WriteAllText((Join-Path -Path $existingFlutterPath -ChildPath 'old.txt'), 'old')
        Mock -CommandName Remove-Item -ModuleName PSWinUtil -MockWith {}
        Mock -CommandName Remove-Item -ModuleName PSWinUtil -MockWith {
            throw 'backup cleanup failure'
        } -ParameterFilter { $LiteralPath -like '*.flutter-backup-*' }

        $result = Install-WUFlutterSdk -DestinationPath $script:DestinationPath 3>&1
        $flutterPath = Join-Path -Path $script:DestinationPath -ChildPath 'flutter'

        $result | Where-Object { $_ -is [System.Management.Automation.WarningRecord] } |
            Should -Not -BeNullOrEmpty
        Test-Path -LiteralPath (Join-Path -Path $flutterPath -ChildPath 'bin\flutter.bat') -PathType Leaf |
            Should -BeTrue
        Get-ChildItem -LiteralPath $script:DestinationPath -Directory -Filter '.flutter-backup-*' |
            Should -HaveCount 1
    }

    It 'keeps an existing installation when the extracted SDK cannot be placed' {
        $existingFlutterPath = Join-Path -Path $script:DestinationPath -ChildPath 'flutter'
        New-Item -Path $existingFlutterPath -ItemType Directory -Force | Out-Null
        $oldFilePath = Join-Path -Path $existingFlutterPath -ChildPath 'old.txt'
        [IO.File]::WriteAllText($oldFilePath, 'old')
        Remove-Item -LiteralPath $script:PackagePath -Force
        $invalidSource = Join-Path -Path $TestDrive -ChildPath 'InvalidPackageSource'
        New-Item -Path $invalidSource -ItemType Directory | Out-Null
        [IO.File]::WriteAllText(
            (Join-Path -Path $invalidSource -ChildPath 'unexpected.txt'),
            'invalid'
        )
        [IO.Compression.ZipFile]::CreateFromDirectory($invalidSource, $script:PackagePath)

        {
            Install-WUFlutterSdk -DestinationPath $script:DestinationPath
        } | Should -Throw

        Test-Path -LiteralPath $oldFilePath -PathType Leaf | Should -BeTrue
    }

    It 'restores an existing installation when PATH configuration fails' {
        $existingFlutterPath = Join-Path -Path $script:DestinationPath -ChildPath 'flutter'
        New-Item -Path $existingFlutterPath -ItemType Directory -Force | Out-Null
        $oldFilePath = Join-Path -Path $existingFlutterPath -ChildPath 'old.txt'
        [IO.File]::WriteAllText($oldFilePath, 'old')
        Mock -CommandName Add-WUPathEnvironmentVariable -ModuleName PSWinUtil -MockWith {
            if ($Scope -eq 'User') {
                throw 'PATH update failure'
            }
        }

        {
            Install-WUFlutterSdk -DestinationPath $script:DestinationPath
        } | Should -Throw '*PATH update failure*'

        Test-Path -LiteralPath $oldFilePath -PathType Leaf | Should -BeTrue
        Test-Path -LiteralPath (Join-Path -Path $existingFlutterPath -ChildPath 'bin\flutter.bat') |
            Should -BeFalse
    }

    It 'restores an existing installation when flutter version fails' {
        $existingFlutterPath = Join-Path -Path $script:DestinationPath -ChildPath 'flutter'
        New-Item -Path $existingFlutterPath -ItemType Directory -Force | Out-Null
        $oldFilePath = Join-Path -Path $existingFlutterPath -ChildPath 'old.txt'
        [IO.File]::WriteAllText($oldFilePath, 'old')
        $packageSource = Join-Path -Path $TestDrive -ChildPath 'FlutterPackageSource'
        [IO.File]::WriteAllText(
            (Join-Path -Path $packageSource -ChildPath 'flutter\bin\flutter.bat'),
            "@echo off`nexit /b 7"
        )
        Remove-Item -LiteralPath $script:PackagePath
        [IO.Compression.ZipFile]::CreateFromDirectory($packageSource, $script:PackagePath)

        {
            Install-WUFlutterSdk -DestinationPath $script:DestinationPath
        } | Should -Throw '*exit_code*7*'

        Test-Path -LiteralPath $oldFilePath -PathType Leaf | Should -BeTrue
    }

    It 'restores an existing installation when dart version fails' {
        $existingFlutterPath = Join-Path -Path $script:DestinationPath -ChildPath 'flutter'
        New-Item -Path $existingFlutterPath -ItemType Directory -Force | Out-Null
        $oldFilePath = Join-Path -Path $existingFlutterPath -ChildPath 'old.txt'
        [IO.File]::WriteAllText($oldFilePath, 'old')
        $packageSource = Join-Path -Path $TestDrive -ChildPath 'FlutterPackageSource'
        [IO.File]::WriteAllText(
            (Join-Path -Path $packageSource -ChildPath 'flutter\bin\dart.bat'),
            "@echo off`nexit /b 8"
        )
        Remove-Item -LiteralPath $script:PackagePath
        [IO.Compression.ZipFile]::CreateFromDirectory($packageSource, $script:PackagePath)

        {
            Install-WUFlutterSdk -DestinationPath $script:DestinationPath
        } | Should -Throw '*exit_code*8*'

        Test-Path -LiteralPath $oldFilePath -PathType Leaf | Should -BeTrue
    }
}
