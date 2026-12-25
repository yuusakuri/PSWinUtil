BeforeAll {
    . (Join-Path -Path $PSScriptRoot -ChildPath '../TestBootstrap.ps1')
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

    It 'accepts numeric RubyInstaller revisions as stable versions' {
        Mock Invoke-WUNativeCommand -ModuleName PSWinUtil {
            $outputText = @('Version', '-------', '4.0.7-1', '4.0.6-2', '4.0.5') -join [Environment]::NewLine
            [PSWinUtil.NativeCommandResult]::new($true, 0, $outputText, '')
        }
        Get-WURubyVersion -Latest | Should -BeExactly '4.0.7-1'
        @(Get-WURubyVersion) | Should -Be @('4.0.7-1', '4.0.6-2', '4.0.5')
    }

    It 'moves an older <Command> bin ahead of the currently selected version' -ForEach @(
        @{ Command = 'Set-WUJdkVersion'; Executables = @('java.exe', 'javac.exe') }
        @{ Command = 'Set-WURubyVersion'; Executables = @('ruby.exe') }
        @{ Command = 'Set-WUFlutterSdkVersion'; Executables = @('flutter.bat') }
    ) {
        $first = Join-Path $TestDrive 'first sdk'
        $second = Join-Path $TestDrive 'second sdk'
        $firstBin = Join-Path $first 'bin'
        $secondBin = Join-Path $second 'bin'
        foreach ($directory in $firstBin, $secondBin) {
            [IO.Directory]::CreateDirectory($directory) | Out-Null
            foreach ($file in $Executables) {
                [IO.File]::WriteAllText((Join-Path $directory $file), 'fixture')
            }
        }
        $originalPath = $env:Path
        $originalJavaHome = $env:JAVA_HOME
        $originalRubyHome = $env:RUBY_HOME
        try {
            $env:Path = "C:\Unrelated;$secondBin;$firstBin"
            & $Command -LiteralPath $first -Scope Process -WhatIf
            $env:Path | Should -BeExactly "C:\Unrelated;$secondBin;$firstBin"

            & $Command -LiteralPath $first -Scope Process
            ($env:Path -split ';') | Should -Be @($firstBin, 'C:\Unrelated', $secondBin)
        } finally {
            $env:Path = $originalPath
            $env:JAVA_HOME = $originalJavaHome
            $env:RUBY_HOME = $originalRubyHome
        }
    }

    It 'filters Flutter releases to the requested architecture and channel' {
        Mock Invoke-RestMethod -ModuleName PSWinUtil {
            @{ releases = @(
                    @{ version = '3.51.0'; channel = 'beta'; dart_sdk_arch = 'arm64' }
                    @{ version = '3.50.1'; channel = 'stable'; arch = 'arm64'; dart_sdk_arch = 'x64' }
                    @{ version = '3.49.1'; channel = 'stable'; dart_sdk_arch = 'x64' }
                )
            }
        }
        Get-WUFlutterSdkVersion -Architecture arm64 -Latest | Should -Be '3.50.1'
    }
}
