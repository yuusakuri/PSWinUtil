<#
.SYNOPSIS
Installs PSWinUtil for the current user from GitHub Releases.

.DESCRIPTION
Downloads the PSWinUtil module package attached to a GitHub release, checks its SHA-256 digest and module manifest, and installs it in the current user's Windows PowerShell module directory. Run the installer again to update PSWinUtil.

.PARAMETER Version
Release version to install, such as 2.0.0 or 2.0.0-preview1. The latest stable release is installed when omitted.

.PARAMETER Prerelease
Installs the latest release, including previews, when Version is omitted.

.PARAMETER ModulePath
Module directory to install into. Defaults to WindowsPowerShell\Modules in the current user's Documents folder.

.EXAMPLE
irm https://raw.githubusercontent.com/yuusakuri/PSWinUtil/master/install.ps1 | iex

Installs the latest stable release.

.EXAMPLE
& ([scriptblock]::Create((irm https://raw.githubusercontent.com/yuusakuri/PSWinUtil/master/install.ps1))) -Prerelease

Installs the latest release, including previews.
#>
[CmdletBinding()]
param(
    [Parameter()]
    [string]$Version,

    [Parameter()]
    [switch]$Prerelease,

    [Parameter()]
    [string]$ModulePath
)

# Run in a child scope so that `irm | iex` leaves no functions or preferences in the caller's session.
& {
    param(
        [string]$RequestedVersion,
        [bool]$IncludePrerelease,
        [string]$RequestedModulePath
    )

    Set-StrictMode -Version 2.0
    $ErrorActionPreference = 'Stop'
    $ProgressPreference = 'SilentlyContinue'

    $moduleName = 'PSWinUtil'

    function ConvertTo-InstallerVersion {
        param(
            [Parameter(Mandatory = $true)]
            [string]$Value
        )

        $normalized = $Value.Trim() -replace '^v', ''
        if ($normalized -notmatch '^(0|[1-9][0-9]*)\.(0|[1-9][0-9]*)\.(0|[1-9][0-9]*)(-[0-9A-Za-z]+)?$') {
            throw "Invalid PSWinUtil version: $Value"
        }

        $normalized
    }

    function Get-InstallerRelease {
        param(
            [string]$ReleaseVersion
        )

        $requestHeaders = @{
            Accept = 'application/vnd.github+json'
            'User-Agent' = 'PSWinUtil-installer'
        }
        $uri = 'https://api.github.com/repos/yuusakuri/PSWinUtil/releases?per_page=100'
        if ($ReleaseVersion) {
            $uri = "https://api.github.com/repos/yuusakuri/PSWinUtil/releases/tags/v$ReleaseVersion"
        }

        try {
            # Windows PowerShell returns a JSON array as one object, so enumerate it explicitly.
            @(Invoke-RestMethod -Uri $uri -Headers $requestHeaders -UseBasicParsing | ForEach-Object { $_ })
        } catch {
            if ($ReleaseVersion) {
                throw "PSWinUtil release v$ReleaseVersion was not found. $($_.Exception.Message)"
            }

            throw "Could not read PSWinUtil releases from GitHub. $($_.Exception.Message)"
        }
    }

    function Select-InstallerRelease {
        param(
            [object[]]$Release,
            [string]$ReleaseVersion,
            [bool]$AllowPrerelease
        )

        $candidates = foreach ($item in $Release) {
            if ($item.draft -or ($item.prerelease -and -not ($ReleaseVersion -or $AllowPrerelease))) {
                continue
            }

            $itemVersion = [string]$item.tag_name -replace '^v', ''
            $assetName = "$moduleName-$itemVersion.zip"
            $asset = @($item.assets | Where-Object { $_.name -eq $assetName }) | Select-Object -First 1
            if ($null -ne $asset) {
                [pscustomobject]@{
                    Version = $itemVersion
                    Asset = $asset
                    PublishedAt = [datetime]$item.published_at
                }
            }
        }

        $selected = @($candidates | Sort-Object -Property PublishedAt -Descending) | Select-Object -First 1
        if ($null -ne $selected) {
            return $selected
        }

        if ($ReleaseVersion) {
            throw "PSWinUtil release v$ReleaseVersion has no $moduleName-$ReleaseVersion.zip package."
        }
        if (-not $AllowPrerelease) {
            throw 'No stable PSWinUtil release package was found. Run the installer with -Prerelease to install the latest preview.'
        }

        throw 'No PSWinUtil release package was found.'
    }

    function Get-InstallerAssetHash {
        param(
            [Parameter(Mandatory = $true)]
            [object]$Asset
        )

        $digest = $Asset.PSObject.Properties['digest']
        if ($null -eq $digest -or -not ([string]$digest.Value -match '^sha256:(?<Hash>[0-9A-Fa-f]{64})$')) {
            throw "The release package $($Asset.name) has no SHA-256 digest."
        }

        $Matches['Hash']
    }

    function Get-InstallerPackageVersion {
        param(
            [Parameter(Mandatory = $true)]
            [string]$ManifestPath
        )

        if (-not (Test-Path -LiteralPath $ManifestPath -PathType Leaf)) {
            throw "The release package does not contain $moduleName\$moduleName.psd1."
        }

        Test-ModuleManifest -Path $ManifestPath -ErrorAction Stop | Out-Null
        $manifest = Import-PowerShellDataFile -LiteralPath $ManifestPath
        $label = ''
        $privateData = $manifest['PrivateData']
        if ($privateData -is [hashtable] -and $privateData['PSData'] -is [hashtable]) {
            $label = [string]$privateData['PSData']['Prerelease']
        }

        $moduleVersion = [string]$manifest['ModuleVersion']
        [pscustomobject]@{
            ModuleVersion = $moduleVersion
            Version = if ($label) { "$moduleVersion-$label" } else { $moduleVersion }
        }
    }

    function Install-InstallerDirectory {
        param(
            [Parameter(Mandatory = $true)]
            [string]$Source,

            [Parameter(Mandatory = $true)]
            [string]$Destination,

            [Parameter(Mandatory = $true)]
            [string]$BackupPath
        )

        if (Test-Path -LiteralPath $Destination) {
            try {
                Move-Item -LiteralPath $Destination -Destination $BackupPath
            } catch {
                throw "Could not replace $Destination. Close Windows PowerShell windows that use PSWinUtil and run the installer again. $($_.Exception.Message)"
            }
        }

        try {
            Move-Item -LiteralPath $Source -Destination $Destination
        } catch {
            $installError = $_
            if (Test-Path -LiteralPath $BackupPath) {
                try {
                    Move-Item -LiteralPath $BackupPath -Destination $Destination
                } catch {
                    throw "Could not install PSWinUtil in $Destination or restore the previous installation. The previous installation is kept in $BackupPath. $($installError.Exception.Message)"
                }
            }

            throw $installError
        }

        # Delete the previous installation only after the new one is in place.
        if (Test-Path -LiteralPath $BackupPath) {
            Remove-Item -LiteralPath $BackupPath -Recurse -Force -ErrorAction SilentlyContinue
        }
    }

    function Test-InstallerModulePath {
        param(
            [Parameter(Mandatory = $true)]
            [string]$Path
        )

        $target = $Path.TrimEnd('\')
        foreach ($entry in @($env:PSModulePath -split ';')) {
            if ($entry -and $entry.TrimEnd('\') -eq $target) {
                return $true
            }
        }

        $false
    }

    function Get-InstallerSessionExecutionPolicy {
        # The Process scope ends with this window, so it is skipped: new windows use the other scopes.
        foreach ($scope in @('MachinePolicy', 'UserPolicy', 'CurrentUser', 'LocalMachine')) {
            $policy = [string](Get-ExecutionPolicy -Scope $scope)
            if ($policy -ne 'Undefined') {
                break
            }
        }

        if ($policy -eq 'Undefined' -or $policy -eq 'Default') {
            # Windows uses Restricted on client editions and RemoteSigned on server editions.
            $productType = (Get-CimInstance -ClassName Win32_OperatingSystem -Property ProductType).ProductType
            $policy = if ($productType -eq 1) { 'Restricted' } else { 'RemoteSigned' }
        }

        [pscustomobject]@{
            Policy = $policy
            GroupPolicy = $scope -eq 'MachinePolicy' -or $scope -eq 'UserPolicy'
        }
    }

    if ($PSVersionTable.PSEdition -ne 'Desktop' -or $PSVersionTable.PSVersion -lt [version]'5.1') {
        throw 'PSWinUtil requires Windows PowerShell 5.1. Run this command in Windows PowerShell (powershell.exe).'
    }

    # Zero lets Windows choose the TLS version. Otherwise, allow TLS 1.2 and later only.
    $protocol = [Net.ServicePointManager]::SecurityProtocol
    if ([int]$protocol -ne 0) {
        $oldProtocols = [Net.SecurityProtocolType]'Ssl3, Tls, Tls11'
        [Net.ServicePointManager]::SecurityProtocol = ($protocol -band -bnot $oldProtocols) -bor [Net.SecurityProtocolType]::Tls12
    }

    $releaseVersion = ''
    if ($RequestedVersion) {
        $releaseVersion = ConvertTo-InstallerVersion -Value $RequestedVersion
    }

    if (-not $RequestedModulePath) {
        $documents = [Environment]::GetFolderPath('MyDocuments')
        if (-not $documents) {
            throw 'The current user has no Documents folder. Specify -ModulePath.'
        }

        $RequestedModulePath = Join-Path -Path $documents -ChildPath 'WindowsPowerShell\Modules'
    }

    $modulesRoot = [IO.Path]::GetFullPath($RequestedModulePath)
    $releases = Get-InstallerRelease -ReleaseVersion $releaseVersion
    $selection = Select-InstallerRelease -Release $releases -ReleaseVersion $releaseVersion -AllowPrerelease $IncludePrerelease
    $expectedHash = Get-InstallerAssetHash -Asset $selection.Asset

    $packageRoot = Join-Path -Path $modulesRoot -ChildPath $moduleName
    New-Item -Path $packageRoot -ItemType Directory -Force | Out-Null
    $workId = [guid]::NewGuid().ToString('N')
    $stagingPath = Join-Path -Path $packageRoot -ChildPath ".install-$workId"
    $backupPath = Join-Path -Path $packageRoot -ChildPath ".previous-$workId"

    try {
        New-Item -Path $stagingPath -ItemType Directory | Out-Null
        $archivePath = Join-Path -Path $stagingPath -ChildPath $selection.Asset.name
        $downloadParameters = @{
            Uri = $selection.Asset.browser_download_url
            OutFile = $archivePath
            Headers = @{ 'User-Agent' = 'PSWinUtil-installer' }
            UseBasicParsing = $true
        }
        Invoke-WebRequest @downloadParameters

        $actualHash = (Get-FileHash -LiteralPath $archivePath -Algorithm SHA256).Hash
        if ($actualHash -ne $expectedHash) {
            throw "The SHA-256 digest of $($selection.Asset.name) does not match the release. Expected $expectedHash, but got $actualHash."
        }

        $expandedPath = Join-Path -Path $stagingPath -ChildPath 'expanded'
        Expand-Archive -LiteralPath $archivePath -DestinationPath $expandedPath
        $sourcePath = Join-Path -Path $expandedPath -ChildPath $moduleName
        $package = Get-InstallerPackageVersion -ManifestPath (Join-Path -Path $sourcePath -ChildPath "$moduleName.psd1")
        if ($package.Version -ne $selection.Version) {
            throw "The release package contains PSWinUtil $($package.Version), not $($selection.Version)."
        }

        $destination = Join-Path -Path $packageRoot -ChildPath $package.ModuleVersion
        Install-InstallerDirectory -Source $sourcePath -Destination $destination -BackupPath $backupPath
    } finally {
        # The backup is not deleted here: it may be the only copy of the previous installation.
        if (Test-Path -LiteralPath $stagingPath) {
            Remove-Item -LiteralPath $stagingPath -Recurse -Force -ErrorAction SilentlyContinue
        }
    }

    if (-not (Test-InstallerModulePath -Path $modulesRoot)) {
        Write-Warning "$modulesRoot is not in PSModulePath. Import PSWinUtil by its full path or add the directory to PSModulePath."
    }

    $sessionPolicy = Get-InstallerSessionExecutionPolicy
    if ($sessionPolicy.Policy -eq 'Restricted' -or $sessionPolicy.Policy -eq 'AllSigned') {
        if ($sessionPolicy.GroupPolicy) {
            Write-Warning "Group Policy sets the execution policy to $($sessionPolicy.Policy), which prevents loading PSWinUtil. Set-ExecutionPolicy cannot change it; ask your administrator to allow RemoteSigned."
        } else {
            Write-Warning "The execution policy $($sessionPolicy.Policy) prevents loading PSWinUtil in new windows. To allow it for the current user, run: Set-ExecutionPolicy -Scope CurrentUser -ExecutionPolicy RemoteSigned -Force"
        }
    }

    "PSWinUtil $($selection.Version) was installed in $destination. Open a new Windows PowerShell window to use it."
} -RequestedVersion $Version -IncludePrerelease $Prerelease.IsPresent -RequestedModulePath $ModulePath
