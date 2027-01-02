function Install-WUAndroidSdkPlatform {
    [CmdletBinding(SupportsShouldProcess = $true)]
    param(
        [Parameter(Mandatory = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$ApiVersion,

        [Parameter()]
        [Alias('PlatformPackageVersion')]
        [ValidatePattern('^[0-9]+\.[0-9]+\.[0-9]+$')]
        [string]$PackageVersion
    )

    $platformPath = Join-Path -Path $env:ANDROID_HOME -ChildPath "platforms\android-$ApiVersion"
    $androidJarPath = Join-Path -Path $platformPath -ChildPath 'android.jar'
    $hasPackageVersion = $PSBoundParameters.ContainsKey('PackageVersion')
    if (-not $hasPackageVersion -and (Test-Path -LiteralPath $androidJarPath)) {
        return
    }

    $package = "platforms/android-$ApiVersion"
    if ($hasPackageVersion) {
        $package = "$package@$PackageVersion"
    }
    $arguments = @('--no-metrics', 'sdk', 'install', $package)
    if ($hasPackageVersion) {
        $arguments += '--force'
    }
    if (-not $PSCmdlet.ShouldProcess("Android SDK Platform package '$package'", 'Install Android SDK component')) {
        return
    }
    Invoke-WUNativeCommand -Command 'android.exe' -ArgumentList $arguments -CaptureOutput -ContinueExitCodes @(-1073740791) -ErrorAction Stop |
        Out-Null
}
