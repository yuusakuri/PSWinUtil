function Install-WUAndroidPlatformTool {
    [CmdletBinding(SupportsShouldProcess = $true)]
    param(
        [Parameter()]
        [Alias('PlatformToolsVersion')]
        [ValidatePattern('^[0-9]+\.[0-9]+\.[0-9]+$')]
        [string]$Version
    )

    $platformToolsPath = Join-Path -Path $env:ANDROID_HOME -ChildPath 'platform-tools'
    $adbPath = Join-Path -Path $platformToolsPath -ChildPath 'adb.exe'
    $hasVersion = $PSBoundParameters.ContainsKey('Version')
    if (-not $hasVersion -and (Test-Path -LiteralPath $adbPath)) {
        return
    }

    $package = if ($hasVersion) { "platform-tools@$Version" } else { 'platform-tools' }
    $arguments = @('--no-metrics', 'sdk', 'install', $package)
    if ($hasVersion) {
        $arguments += '--force'
    }
    if (-not $PSCmdlet.ShouldProcess("Platform Tools package '$package'", 'Install Android SDK component')) {
        return
    }
    Invoke-WUNativeCommand -Command 'android.exe' -ArgumentList $arguments -CaptureOutput -ContinueExitCodes @(-1073740791) -ErrorAction Stop |
        Out-Null
}
