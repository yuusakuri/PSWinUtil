function Install-WUFlutterSdk {
    [CmdletBinding(SupportsShouldProcess = $true)]
    [OutputType([System.IO.DirectoryInfo])]
    param(
        [Parameter(
            Position = 0,
            ValueFromPipeline = $true,
            ValueFromPipelineByPropertyName = $true
        )]
        [AllowEmptyString()]
        [string]$Version,

        [Parameter()]
        [ValidateSet('stable', 'beta')]
        [string]$Channel = 'stable',

        [Parameter()]
        [ValidateSet('x64', 'arm64')]
        [string]$Architecture = $(Format-FlutterSystemArchitectureString -Architecture (Get-SystemArchitecture)),

        [Parameter()]
        [ValidateNotNullOrEmpty()]
        [string]$DestinationPath = $env:USERPROFILE
    )

    process {
        $fullDestinationPath = ConvertTo-WUFullPath -Path $DestinationPath
        $flutterPath = Join-Path -Path $fullDestinationPath -ChildPath 'flutter'

        $versionDescription = if ([string]::IsNullOrWhiteSpace($Version)) { "current $Channel" } else { $Version }
        $actionDescription = "Install Flutter SDK $versionDescription for $Architecture"
        if (-not $PSCmdlet.ShouldProcess($flutterPath, $actionDescription)) {
            return
        }

        $temporaryDirectory = Join-Path -Path ([IO.Path]::GetTempPath()) -ChildPath "PSWinUtil-Flutter-$([guid]::NewGuid().ToString('N'))"
        $stagingDirectory = $null
        $backupPath = $null
        $destinationCreated = $false
        $newInstallationMoved = $false
        $environmentUpdateStarted = $false
        $originalUserPath = $null
        $originalProcessPath = $null
        try {
            if (-not (Test-Path -LiteralPath $fullDestinationPath)) {
                New-Item -Path $fullDestinationPath -ItemType Directory -Force -ErrorAction Stop | Out-Null
                $destinationCreated = $true
            }
            New-Item -Path $temporaryDirectory -ItemType Directory -Force -ErrorAction Stop | Out-Null
            $release = Get-WUFlutterSdkRelease -Version $Version -Channel $Channel -Architecture $Architecture
            $packageFileName = [IO.Path]::GetFileName($release.Uri.AbsolutePath)
            if ([string]::IsNullOrWhiteSpace($packageFileName)) {
                throw "The package file name could not be determined from URL: $($release.Uri)"
            }

            $downloadedPath = Join-Path -Path $temporaryDirectory -ChildPath $packageFileName
            $downloadedPath = Invoke-WUHttpFileDownload -Uri $release.Uri -Path $downloadedPath

            $stagingDirectory = Join-Path -Path $fullDestinationPath -ChildPath ".flutter-install-$([guid]::NewGuid().ToString('N'))"
            New-Item -Path $stagingDirectory -ItemType Directory -ErrorAction Stop | Out-Null

            Add-Type -AssemblyName 'System.IO.Compression.FileSystem' -ErrorAction Stop
            [IO.Compression.ZipFile]::ExtractToDirectory($downloadedPath, $stagingDirectory)
            $stagedFlutterPath = Join-Path -Path $stagingDirectory -ChildPath 'flutter'

            if (Test-Path -LiteralPath $flutterPath -PathType Container) {
                $backupPath = Join-Path -Path $fullDestinationPath -ChildPath ".flutter-backup-$([guid]::NewGuid().ToString('N'))"
                Move-Item -LiteralPath $flutterPath -Destination $backupPath -ErrorAction Stop
            }

            Move-Item -LiteralPath $stagedFlutterPath -Destination $flutterPath -ErrorAction Stop
            $newInstallationMoved = $true

            $flutterBinPath = Join-Path -Path $flutterPath -ChildPath 'bin'
            $originalUserPath = [Environment]::GetEnvironmentVariable(
                'Path',
                [EnvironmentVariableTarget]::User
            )
            $originalProcessPath = [Environment]::GetEnvironmentVariable(
                'Path',
                [EnvironmentVariableTarget]::Process
            )
            $environmentUpdateStarted = $true
            Add-WUPathEnvironmentVariable -Path $flutterBinPath -Scope 'User' -Prepend
            Update-WUProcessEnvironment

            Assert-WUFlutterSdkInstallation

            if ($null -ne $backupPath -and (Test-Path -LiteralPath $backupPath)) {
                try {
                    Remove-Item -LiteralPath $backupPath -Recurse -Force -ErrorAction Stop
                    $backupPath = $null
                } catch {
                    Write-Warning "Flutter SDK was installed, but the previous SDK backup could not be removed at '$backupPath'. $($_.Exception.Message)" -WarningAction Continue
                }
            }

            Get-Item -LiteralPath $flutterPath -ErrorAction Stop
        } catch {
            $operationError = $_
            if ($environmentUpdateStarted) {
                try {
                    [Environment]::SetEnvironmentVariable(
                        'Path',
                        $originalUserPath,
                        [EnvironmentVariableTarget]::User
                    )
                    [Environment]::SetEnvironmentVariable(
                        'Path',
                        $originalProcessPath,
                        [EnvironmentVariableTarget]::Process
                    )
                } catch {
                    $_ | Out-Null
                }
            }
            if ($newInstallationMoved -and (Test-Path -LiteralPath $flutterPath)) {
                Remove-Item -LiteralPath $flutterPath -Recurse -Force -ErrorAction SilentlyContinue
            }
            if ($null -ne $backupPath -and (Test-Path -LiteralPath $backupPath)) {
                Move-Item -LiteralPath $backupPath -Destination $flutterPath -ErrorAction SilentlyContinue
            }
            throw $operationError
        } finally {
            if ($null -ne $stagingDirectory -and (Test-Path -LiteralPath $stagingDirectory)) {
                Remove-Item -LiteralPath $stagingDirectory -Recurse -Force -ErrorAction SilentlyContinue
            }
            if (Test-Path -LiteralPath $temporaryDirectory) {
                Remove-Item -LiteralPath $temporaryDirectory -Recurse -Force -ErrorAction SilentlyContinue
            }
            if (
                $destinationCreated -and
                (Test-Path -LiteralPath $fullDestinationPath) -and
                @(Get-ChildItem -LiteralPath $fullDestinationPath -Force).Count -eq 0
            ) {
                Remove-Item -LiteralPath $fullDestinationPath -Force -ErrorAction SilentlyContinue
            }
        }
    }
}
