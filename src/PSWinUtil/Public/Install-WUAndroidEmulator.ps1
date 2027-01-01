function Install-WUAndroidEmulator {
    [CmdletBinding(SupportsShouldProcess = $true)]
    param(
        [Parameter()]
        [Alias('EmulatorVersion')]
        [ValidatePattern('^[0-9]+\.[0-9]+\.[0-9]+$')]
        [string]$Version
    )

    $emulatorPath = Join-Path -Path $env:ANDROID_HOME -ChildPath 'emulator'
    $emulatorExecutablePath = Join-Path -Path $emulatorPath -ChildPath 'emulator.exe'
    $hasVersion = $PSBoundParameters.ContainsKey('Version')
    if (-not $hasVersion -and (Test-Path -LiteralPath $emulatorExecutablePath)) {
        return
    }

    $package = if ($hasVersion) { "emulator@$Version" } else { 'emulator' }
    $arguments = @('--no-metrics', 'sdk', 'install', $package)
    if ($hasVersion) {
        $arguments += '--force'
    }
    if (-not $PSCmdlet.ShouldProcess("Android Emulator package '$package'", 'Install Android SDK component')) {
        return
    }
    Invoke-WUNativeCommand -Command 'android.exe' -ArgumentList $arguments -CaptureOutput -ContinueExitCodes @(-1073740791) -ErrorAction Stop |
        Out-Null
}
