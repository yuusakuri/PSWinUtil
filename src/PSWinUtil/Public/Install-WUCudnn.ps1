function Install-WUCudnn {
    <#
    .SYNOPSIS
    Installs the selected Windows cuDNN package for CUDA.

    .DESCRIPTION
    Installs the selected Windows cuDNN package for CUDA.

    .PARAMETER Version
    Specifies the version label used in the NVIDIA redistributable manifest.

    .PARAMETER CudaMajorVersion
    Selects the CUDA major version already installed.

    .PARAMETER Destination
    Specifies the destination path.

    .PARAMETER SkipPathUpdate
    Skips adding the cuDNN bin directory to PATH.

    .EXAMPLE
    Install-WUCudnn -Version 9.29.0 -CudaMajorVersion 13

    Installs the selected Windows cuDNN package for CUDA.
    #>
    [CmdletBinding(SupportsShouldProcess = $true)]
    [OutputType([IO.DirectoryInfo])]
    param(
        [Parameter(Mandatory = $true)]
        [ValidatePattern('^\d+\.\d+\.\d+(?:\.\d+)?$')]
        [string]$Version,

        [Parameter(Mandatory = $true)]
        [ValidateRange(11, 99)]
        [int]$CudaMajorVersion,

        [ValidateNotNullOrEmpty()]
        [string]$Destination = (Join-Path -Path $env:LOCALAPPDATA -ChildPath 'Programs\NVIDIA\cuDNN'),

        [switch]$SkipPathUpdate
    )

    if (-not $PSCmdlet.ShouldProcess("cuDNN $Version for CUDA $CudaMajorVersion", 'Installs the selected Windows cuDNN package for CUDA')) {
        return
    }

    $base = 'https://developer.download.nvidia.com/compute/cudnn/redist'
    $release = Invoke-RestMethod -Uri "$base/redistrib_$Version.json" -ErrorAction Stop
    $windows = $release.cudnn.'windows-x86_64'
    $package = $windows."cuda$CudaMajorVersion"
    if (-not $package -and $windows.relative_path -match "_cuda$CudaMajorVersion-archive\.zip$") {
        $package = $windows
    }
    if ($package.relative_path -notmatch '^cudnn/windows-x86_64/cudnn-windows-x86_64-[a-zA-Z0-9_.-]+-archive\.zip$' -or
        $package.sha256 -notmatch '^[a-fA-F0-9]{64}$') {
        throw "The Windows cuDNN package for CUDA $CudaMajorVersion was not found."
    }
    $root = ConvertTo-WUFullPath -Path $Destination
    $directory = Join-Path -Path $root -ChildPath "cudnn-$Version-cuda$CudaMajorVersion"
    $bin = Join-Path -Path $directory -ChildPath 'bin'
    if (-not (Test-Path -LiteralPath $bin -PathType Container)) {
        $work = Join-Path -Path $root -ChildPath ('.download-' + [guid]::NewGuid().ToString('N'))
        [void][IO.Directory]::CreateDirectory($work)
        try {
            $archive = Join-Path -Path $work -ChildPath 'cudnn.zip'
            Invoke-WUHttpFileDownload -Uri "$base/$($package.relative_path)" -Path $archive -Confirm:$false -ErrorAction Stop | Out-Null
            if ((Get-FileHash -LiteralPath $archive -Algorithm SHA256 -ErrorAction Stop).Hash -ine $package.sha256) {
                throw 'The cuDNN download failed SHA-256 verification.'
            }
            $expanded = Join-Path -Path $work -ChildPath 'expanded'
            Expand-Archive -LiteralPath $archive -DestinationPath $expanded -ErrorAction Stop
            $contents = @(Get-ChildItem -LiteralPath $expanded -Directory -ErrorAction Stop)
            if ($contents.Count -ne 1 -or -not (Test-Path -LiteralPath (Join-Path $contents[0].FullName 'bin') -PathType Container)) {
                throw 'The cuDNN archive has an unexpected layout.'
            }
            [IO.Directory]::Move($contents[0].FullName, $directory)
        } finally {
            Remove-Item -LiteralPath $work -Recurse -Force -Confirm:$false -ErrorAction SilentlyContinue
        }
    }
    if (-not $SkipPathUpdate) {
        Add-WUPathEnvironmentVariable -Path $bin -Scope Process, User -Prepend -Confirm:$false -ErrorAction Stop
    }
    Get-Item -LiteralPath $directory
}
