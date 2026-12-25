function Install-WUWaifu2xExtensionGui {
    <#
    .SYNOPSIS
    Installs the latest stable Waifu2x-Extension-GUI portable release.

    .DESCRIPTION
    Downloads the complete Windows x64 release from the publisher on GitHub, verifies its SHA-256 digest, and extracts it to a versioned folder. An existing installation of that release is reused. Other releases and their settings stay in their own folders.

    .PARAMETER Destination
    Specifies the parent directory for versioned installations. The default is the Waifu2x-Extension-GUI folder under the current user's local Programs directory.

    .EXAMPLE
    Install-WUWaifu2xExtensionGui

    Installs the latest stable release and returns the executable path.

    .INPUTS
    None

    .OUTPUTS
    System.String
    #>
    [CmdletBinding(SupportsShouldProcess = $true)]
    [OutputType([string])]
    param(
        [ValidateNotNullOrEmpty()]
        [string]$Destination = (Join-Path -Path $env:LOCALAPPDATA -ChildPath 'Programs\Waifu2x-Extension-GUI')
    )

    $destinationPath = ConvertTo-WUFullPath -Path $Destination
    if (-not $PSCmdlet.ShouldProcess($destinationPath, 'Install the latest Waifu2x-Extension-GUI release')) {
        return
    }
    if ((Get-SystemArchitecture) -ne [System.Runtime.InteropServices.Architecture]::X64) {
        throw 'Waifu2x-Extension-GUI requires Windows x64.'
    }

    $repository = 'AaronFeng753/Waifu2x-Extension-GUI'
    $release = Invoke-RestMethod -Uri "https://api.github.com/repos/$repository/releases/latest" -UseBasicParsing -ErrorAction Stop
    $tag = [string]$release.tag_name
    if ($tag -notmatch '^v[0-9]+(?:\.[0-9]+)+$' -or $release.prerelease -or $release.draft) {
        throw 'No stable Waifu2x-Extension-GUI release was found.'
    }
    $assetName = "Waifu2x-Extension-GUI-$tag-Win64.7z"
    $asset = $release.assets | Where-Object Name -EQ $assetName | Select-Object -First 1
    if (-not $asset -or [string]$asset.digest -notmatch '^sha256:([0-9a-f]{64})$') {
        throw 'The complete Windows x64 release or its SHA-256 digest was not found.'
    }
    $expectedHash = $Matches[1]
    $versionPath = Join-Path -Path $destinationPath -ChildPath $tag
    $executableName = 'Waifu2x-Extension-GUI.exe'
    $executablePath = Join-Path -Path $versionPath -ChildPath $executableName
    if (Test-Path -LiteralPath $executablePath -PathType Leaf) {
        return $executablePath
    }
    if (Test-Path -LiteralPath $versionPath) {
        throw "The installation folder already exists without the executable: $versionPath"
    }

    Assert-WUCommand -Name 'tar.exe'
    $temporaryPath = Join-Path -Path $destinationPath -ChildPath ([guid]::NewGuid().ToString())
    $archivePath = Join-Path -Path $temporaryPath -ChildPath $assetName
    $extractPath = Join-Path -Path $temporaryPath -ChildPath 'extract'
    try {
        $downloadParameters = @{
            Uri = "https://github.com/$repository/releases/download/$tag/$assetName"
            Path = $archivePath
            Confirm = $false
            ErrorAction = 'Stop'
        }
        Invoke-WUHttpFileDownload @downloadParameters | Out-Null
        if ((Get-FileHash -LiteralPath $archivePath -Algorithm SHA256 -ErrorAction Stop).Hash -ne $expectedHash) {
            throw 'The Waifu2x-Extension-GUI archive did not match the expected SHA-256 digest.'
        }

        [System.IO.Directory]::CreateDirectory($extractPath) | Out-Null
        $arguments = @('-xf', $archivePath, '-C', $extractPath)
        Invoke-WUNativeCommand -Command 'tar.exe' -ArgumentList $arguments -WhatIf:$false -Confirm:$false -ErrorAction Stop | Out-Null
        $packagePath = Join-Path -Path $extractPath -ChildPath 'waifu2x-extension-gui'
        $packageExecutable = Join-Path -Path $packagePath -ChildPath $executableName
        if (-not (Test-Path -LiteralPath $packageExecutable -PathType Leaf)) {
            throw 'The Waifu2x-Extension-GUI executable was not found in the archive.'
        }
        [System.IO.Directory]::Move($packagePath, $versionPath)
        $executablePath
    } finally {
        if (Test-Path -LiteralPath $temporaryPath -PathType Container) {
            Remove-Item -LiteralPath $temporaryPath -Recurse -Force -Confirm:$false -ErrorAction Stop
        }
    }
}
