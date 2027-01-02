function Install-WUAndroidCommandLineTool {
    [CmdletBinding(SupportsShouldProcess = $true)]
    param(
        [Parameter()]
        [Alias('CommandLineToolsVersion')]
        [ValidatePattern('^(latest|[0-9]+\.[0-9]+)$')]
        [string]$Version = 'latest'
    )

    $toolsPath = Join-Path -Path $env:ANDROID_HOME -ChildPath "cmdline-tools\$Version\bin"
    $sdkManagerPath = Join-Path -Path $toolsPath -ChildPath 'sdkmanager.bat'
    if (Test-Path -LiteralPath $sdkManagerPath) {
        return
    }

    $package = "cmdline-tools/$Version"
    $arguments = @('--no-metrics', 'sdk', 'install', $package)
    if (-not $PSCmdlet.ShouldProcess("Command-Line Tools package '$Version'", 'Install Android SDK component')) {
        return
    }
    Invoke-WUNativeCommand -Command 'android.exe' -ArgumentList $arguments -CaptureOutput -ContinueExitCodes @(-1073740791) -ErrorAction Stop |
        Out-Null
}
