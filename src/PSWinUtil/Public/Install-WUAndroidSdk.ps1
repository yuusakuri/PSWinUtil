function Install-WUAndroidSdk {
    [CmdletBinding(SupportsShouldProcess = $true)]
    [OutputType([System.IO.DirectoryInfo])]
    param(
        [Parameter()]
        [ValidateRange(1, 2147483647)]
        [int]$PlatformVersion,

        [Parameter()]
        [ValidatePattern('^[0-9]+\.[0-9]+\.[0-9]+$')]
        [string]$BuildToolsVersion,

        [Parameter()]
        [ValidatePattern('^(latest|[0-9]+\.[0-9]+)$')]
        [string]$CommandLineToolsVersion = 'latest',

        [Parameter()]
        [ValidatePattern('^[0-9]+\.[0-9]+\.[0-9]+$')]
        [string]$PlatformToolsVersion,

        [Parameter()]
        [ValidatePattern('^[0-9]+\.[0-9]+\.[0-9]+$')]
        [string]$EmulatorVersion,

        [Parameter()]
        [ValidatePattern('^[0-9]+\.[0-9]+\.[0-9]+$')]
        [string]$PlatformPackageVersion
    )

    if (-not $PSCmdlet.ShouldProcess('Android SDK', 'Install and configure Android SDK')) {
        return
    }

    if ([string]::IsNullOrWhiteSpace($env:ANDROID_HOME)) {
        $env:ANDROID_HOME = Join-Path -Path $env:LOCALAPPDATA -ChildPath 'Android\Sdk'
    }
    Set-WUEnvironmentVariable -Name 'ANDROID_HOME' -Value $env:ANDROID_HOME -Scope User, Process
    Remove-WUEnvironmentVariable -Name 'ANDROID_SDK_ROOT' -Scope User, Process

    Install-WUAndroidCli
    $resolvedPlatformVersion = if ($PSBoundParameters.ContainsKey('PlatformVersion')) {
        [string]$PlatformVersion
    } else {
        $null
    }
    $resolvedBuildToolsVersion = if ($PSBoundParameters.ContainsKey('BuildToolsVersion')) {
        $BuildToolsVersion
    } else {
        $null
    }
    if ($null -eq $resolvedPlatformVersion -or $null -eq $resolvedBuildToolsVersion) {
        if ($null -eq $resolvedPlatformVersion) {
            $resolvedPlatformVersion = Get-WUAndroidSdkPackageVersion -Component Platform -Latest
        }
        if ($null -eq $resolvedBuildToolsVersion) {
            $resolvedBuildToolsVersion = Get-WUAndroidSdkPackageVersion -Component BuildTools -Latest
        }
    }

    $buildToolsRoot = Join-Path -Path $env:ANDROID_HOME -ChildPath 'build-tools'

    $platformToolsParameters = Select-WUBoundParameter -BoundParameters $PSBoundParameters -Name 'PlatformToolsVersion'
    Install-WUAndroidPlatformTool @platformToolsParameters

    $platformParameters = @{ ApiVersion = $resolvedPlatformVersion }
    $platformParameters += Select-WUBoundParameter -BoundParameters $PSBoundParameters -Name 'PlatformPackageVersion'
    Install-WUAndroidSdkPlatform @platformParameters

    Install-WUAndroidBuildTool -Version $resolvedBuildToolsVersion

    $emulatorParameters = Select-WUBoundParameter -BoundParameters $PSBoundParameters -Name 'EmulatorVersion'
    Install-WUAndroidEmulator @emulatorParameters

    Install-WUAndroidCommandLineTool -Version $CommandLineToolsVersion

    Set-WUAndroidBuildToolsLatest -BuildToolsPath $buildToolsRoot -Version $resolvedBuildToolsVersion
    $userPaths = @(
        '%ANDROID_HOME%\platform-tools'
        '%ANDROID_HOME%\emulator'
        '%ANDROID_HOME%\build-tools\latest'
        "%ANDROID_HOME%\cmdline-tools\$CommandLineToolsVersion\bin"
    )
    Add-WUPathEnvironmentVariable -Path $userPaths -Scope 'User' -Prepend
    Update-WUProcessEnvironment

    Assert-WUCommand -Name @('adb.exe', 'aapt2.exe', 'emulator.exe', 'avdmanager.bat')

    return [System.IO.DirectoryInfo]::new($env:ANDROID_HOME)
}
