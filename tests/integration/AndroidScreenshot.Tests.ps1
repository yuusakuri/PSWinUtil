BeforeAll {
    . (Join-Path -Path $PSScriptRoot -ChildPath '../TestBootstrap.ps1')

    # A fake adb.exe: "exec-out screencap -p" writes a PNG signature followed by the device serial, and "devices"
    # lists one ready emulator. Hosted runners cannot boot a real emulator.
    $script:FakeDirectory = Join-Path -Path $TestDrive -ChildPath 'fake adb'
    New-Item -Path $script:FakeDirectory -ItemType Directory | Out-Null
    $fakeCommand = Join-Path -Path $repositoryRoot -ChildPath 'artifacts/bin/PSWinUtil.FakeCommand/net472/PSWinUtil.FakeCommand.exe'
    Copy-Item -LiteralPath $fakeCommand -Destination (Join-Path -Path $script:FakeDirectory -ChildPath 'adb.exe')
}

Describe 'Android screenshots' {
    BeforeEach {
        $script:SavedPath = $env:Path
        $env:Path = "$script:FakeDirectory;$env:Path"
        $env:PSWINUTIL_FAKE_ADB_EMPTY = $null
        $script:Output = Join-Path -Path $TestDrive -ChildPath "screens $([guid]::NewGuid())"
        New-Item -Path $script:Output -ItemType Directory | Out-Null
        Mock Start-Sleep -ModuleName PSWinUtil
    }

    AfterEach {
        $env:Path = $script:SavedPath
        Remove-Item -Path Env:PSWINUTIL_FAKE_ADB_EMPTY -ErrorAction SilentlyContinue
    }

    It 'saves the exact bytes of a screenshot and refuses to replace a file without Force' {
        $path = Join-Path -Path $script:Output -ChildPath 'screen.png'

        $result = Get-WUAndroidDeviceScreenshot -Serial 'emulator-5554' -LiteralPath $path

        $result.FullName | Should -Be $path
        [BitConverter]::ToString([IO.File]::ReadAllBytes($path)) | Should -BeExactly ('89-50-4E-47-0D-0A-1A-0A-' + [BitConverter]::ToString([Text.Encoding]::ASCII.GetBytes('emulator-5554')))
        { Get-WUAndroidDeviceScreenshot -Serial 'emulator-5554' -LiteralPath $path } | Should -Throw '*already exists*'
        Get-WUAndroidDeviceScreenshot -Serial 'emulator-5554' -LiteralPath $path -Force | Out-Null
    }

    It 'leaves no file when the device returns no image' {
        $env:PSWINUTIL_FAKE_ADB_EMPTY = '1'
        $path = Join-Path -Path $script:Output -ChildPath 'empty.png'

        { Get-WUAndroidDeviceScreenshot -Serial 'emulator-5554' -LiteralPath $path } | Should -Throw '*did not return a screenshot*'
        @(Get-ChildItem -LiteralPath $script:Output) | Should -HaveCount 0
    }

    It 'saves the requested number of screenshots' {
        Start-WUAndroidScreenCapture -LiteralPath $script:Output -Serial 'emulator-5554' -Count 3 -IntervalSeconds 1

        @(Get-ChildItem -LiteralPath $script:Output -Filter 'screen-*.png') | Should -HaveCount 3
    }

    It 'saves nothing with WhatIf' {
        Get-WUAndroidDeviceScreenshot -Serial 'emulator-5554' -LiteralPath (Join-Path -Path $script:Output -ChildPath 'preview.png') -WhatIf
        Start-WUAndroidScreenCapture -LiteralPath (Join-Path -Path $script:Output -ChildPath 'series') -Count 1 -WhatIf

        @(Get-ChildItem -LiteralPath $script:Output) | Should -HaveCount 0
    }
}
