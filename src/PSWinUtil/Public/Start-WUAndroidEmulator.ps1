function Start-WUAndroidEmulator {
    [CmdletBinding(SupportsShouldProcess = $true)]
    [OutputType([System.Diagnostics.Process])]
    param(
        [Parameter()]
        [ArgumentCompleter({
                # PowerShell supplies the completion prefix as the third argument.
                $wordToComplete = [string]$args[2]

                try {
                    $names = @(Get-WUAndroidEmulator -ErrorAction Stop)
                    foreach ($avdName in $names) {
                        if ($avdName.StartsWith($wordToComplete.Trim("'`""), [StringComparison]::OrdinalIgnoreCase)) {
                            [System.Management.Automation.CompletionResult]::new(
                                (ConvertTo-WUPSStringLiteral -InputObject $avdName),
                                $avdName,
                                [System.Management.Automation.CompletionResultType]::ParameterValue,
                                $avdName
                            )
                        }
                    }
                } catch {
                    Write-Verbose -Message "Android virtual device completion failed. $($_.Exception.Message)"
                }
            })]
        [ValidateNotNullOrEmpty()]
        [string[]]$Name,

        [Parameter()]
        [ValidateRange(5554, 5682)]
        [ValidateScript({ $_ % 2 -eq 0 })]
        [int]$Port,

        [Parameter()]
        [ValidateRange(1, 3600)]
        [int]$TimeoutSeconds = 300,

        [Parameter()]
        [switch]$NoWait
    )

    if ($PSBoundParameters.ContainsKey('Port') -and
        (-not $PSBoundParameters.ContainsKey('Name') -or $Name.Count -ne 1)) {
        throw 'Port requires exactly one Name.'
    }

    Assert-WUCommand -Name 'emulator.exe'

    $avdNames = @(Get-WUAndroidEmulator -ErrorAction Stop)
    if ($avdNames.Count -eq 0) {
        throw 'No Android virtual device is available.'
    }

    $selectedNames = @($avdNames)
    if ($PSBoundParameters.ContainsKey('Name')) {
        $selectedNames = @(
            foreach ($requestedName in $Name) {
                $matchingNames = @($avdNames | Where-Object { $_ -eq $requestedName })
                if ($matchingNames.Count -eq 0) {
                    throw "The Android virtual device was not found: $requestedName"
                }
                ($matchingNames | Select-Object -First 1)
            }
        )
        if (@($selectedNames | Select-Object -Unique).Count -ne $selectedNames.Count) {
            throw 'Each Android virtual device name can be specified only once.'
        }
    }

    Assert-WUCommand -Name 'adb.exe'

    $approvedNames = @(
        foreach ($selectedName in $selectedNames) {
            $target = "Android virtual device '$selectedName'"
            if ($PSCmdlet.ShouldProcess($target, 'Start Android emulator')) {
                $selectedName
            }
        }
    )
    if ($approvedNames.Count -eq 0) {
        return
    }

    $unavailablePorts = @(Get-WUAndroidEmulatorUnavailablePort -ErrorAction Stop)
    if ($PSBoundParameters.ContainsKey('Port')) {
        if ($Port -in $unavailablePorts) {
            throw "Android emulator console port $Port is unavailable."
        }
        $selectedPorts = @($Port)
    } else {
        $selectedPorts = @(Select-WUAndroidEmulatorPort -UnavailablePort $unavailablePorts -Count $approvedNames.Count)
    }

    $startedEmulators = [System.Collections.Generic.List[object]]::new()
    for ($index = 0; $index -lt $approvedNames.Count; $index++) {
        $selectedName = $approvedNames[$index]
        $selectedPort = $selectedPorts[$index]
        $nameArgument = ConvertTo-WUCommandLineArgument -Argument $selectedName -AlwaysQuote
        $arguments = @('-avd', $nameArgument, '-port', [string]$selectedPort)
        $process = Start-Process -FilePath 'emulator.exe' -ArgumentList $arguments -PassThru -ErrorAction Stop
        $startedEmulator = [pscustomobject]@{
            Name = $selectedName
            Port = $selectedPort
            Serial = "emulator-$selectedPort"
            Process = $process
        }
        $startedEmulators.Add($startedEmulator)
    }

    if (-not $NoWait) {
        Wait-WUAndroidEmulator -Emulator $startedEmulators.ToArray() -TimeoutSeconds $TimeoutSeconds -ErrorAction Stop
    }
    $startedEmulators | ForEach-Object { $_.Process }
}
