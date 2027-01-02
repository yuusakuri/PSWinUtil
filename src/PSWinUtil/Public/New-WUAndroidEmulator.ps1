function New-WUAndroidEmulator {
    [CmdletBinding(SupportsShouldProcess = $true)]
    [OutputType([pscustomobject])]
    param(
        [Parameter()]
        [ValidatePattern('^[A-Za-z0-9][A-Za-z0-9_.-]*$')]
        [string]$Name,

        [Parameter()]
        [ValidatePattern('^[A-Za-z0-9][A-Za-z0-9_. -]*$')]
        [string]$Device,

        [Parameter()]
        [ValidateRange(1, 2147483647)]
        [int]$PlatformVersion,

        [Parameter()]
        [ValidatePattern('^[0-9]+\.[0-9]+\.[0-9]+$')]
        [string]$SystemImageVersion,

        [Parameter()]
        [ValidatePattern('^[a-z0-9_]+$')]
        [string]$SystemImageTag = 'google_apis',

        [Parameter()]
        [ValidateSet('x86_64', 'arm64-v8a', 'x86', 'armeabi-v7a')]
        [string]$Abi = 'x86_64',

        [Parameter()]
        [switch]$Force
    )

    $devices = @(Get-WUAndroidDevice -ErrorAction Stop)
    if (-not $PSBoundParameters.ContainsKey('Device')) {
        $latestDevice = $devices | Where-Object { $_ -match '^pixel_[0-9]+$' } |
            Sort-Object -Property { [int]($_ -replace '^pixel_', '') } -Descending |
            Select-Object -First 1
        if ([string]::IsNullOrWhiteSpace($latestDevice)) {
            throw 'No standard Pixel profile was found. Update Android SDK Command-Line Tools or specify Device.'
        }
        $Device = $latestDevice
    } elseif ($Device -cnotin $devices) {
        throw "Android device profile was not found: $Device"
    }

    $availableImages = @(Get-WUAndroidSystemImage -SystemImageTag $SystemImageTag -Abi $Abi -ErrorAction Stop)
    $availableVersions = @($availableImages | ForEach-Object { $_.PlatformVersion })
    if (-not $PSBoundParameters.ContainsKey('PlatformVersion')) {
        if ($availableVersions.Count -eq 0) {
            throw "No stable Android system image is available for $SystemImageTag/$Abi."
        }
        $PlatformVersion = $availableVersions | Sort-Object -Descending -Unique | Select-Object -First 1
    } elseif ($PlatformVersion -notin $availableVersions) {
        throw "No stable Android API $PlatformVersion system image is available for $SystemImageTag/$Abi."
    }
    $imageVersions = @($availableImages | Where-Object { $_.PlatformVersion -eq $PlatformVersion } |
            ForEach-Object { $_.Version })
    if (-not $PSBoundParameters.ContainsKey('SystemImageVersion')) {
        $SystemImageVersion = $imageVersions | Sort-Object -Property { [version]$_ } -Descending |
            Select-Object -First 1
    } elseif ($SystemImageVersion -notin $imageVersions) {
        throw "No stable Android API $PlatformVersion system image version $SystemImageVersion is available for $SystemImageTag/$Abi."
    }
    if (-not $PSBoundParameters.ContainsKey('Name')) {
        $Name = ($Device -replace ' ', '_') + "_API_$PlatformVersion"
    }

    $existingNames = @(Get-WUAndroidEmulator -ErrorAction Stop)
    if ($Name -in $existingNames -and -not $Force) {
        throw "Android AVD already exists: $Name. Choose another name or specify Force to replace it."
    }

    if (-not $PSCmdlet.ShouldProcess("Android AVD '$Name'", 'Install system image and create')) {
        return
    }

    $sdkPackage = "system-images/android-$PlatformVersion/$SystemImageTag/$Abi"
    $avdPackage = "system-images;android-$PlatformVersion;$SystemImageTag;$Abi"
    $installArguments = @('--no-metrics', 'sdk', 'install', "$sdkPackage@$SystemImageVersion")
    if ($PSBoundParameters.ContainsKey('SystemImageVersion')) {
        $installArguments += '--force'
    }
    Invoke-WUNativeCommand -Command 'android' -ArgumentList $installArguments -CaptureOutput -ContinueExitCodes @(-1073740791) -ErrorAction Stop | Out-Null
    $createArguments = @('create', 'avd', '--name', $Name, '--package', $avdPackage, '--device', $Device)
    if ($Force) {
        $createArguments += '--force'
    }
    Invoke-WUNativeCommand -Command 'avdmanager.bat' -ArgumentList $createArguments -CaptureOutput -ErrorAction Stop | Out-Null

    [pscustomobject]@{
        Name = $Name
        Device = $Device
        PlatformVersion = $PlatformVersion
        SystemImageVersion = $SystemImageVersion
        SystemImage = $avdPackage
    }
}
