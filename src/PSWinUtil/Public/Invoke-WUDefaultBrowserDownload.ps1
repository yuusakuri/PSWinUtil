function Invoke-WUDefaultBrowserDownload {
    [CmdletBinding(SupportsShouldProcess = $true)]
    [OutputType([string])]
    param(
        [Parameter(Mandatory = $true, Position = 0)]
        [ValidateNotNull()]
        [uri]$Uri,

        [Parameter()]
        [ValidateNotNullOrEmpty()]
        [string]$FileName,

        [Parameter()]
        [ValidateNotNullOrEmpty()]
        [string]$DownloadDirectory = "$env:USERPROFILE\Downloads",

        [Parameter()]
        [ValidateRange(1, 86400)]
        [int]$TimeoutSeconds = 240,

        [Parameter()]
        [switch]$Force
    )

    if (-not $Uri.IsAbsoluteUri -or $Uri.Scheme -notin @('http', 'https')) {
        throw 'Uri must be an absolute HTTP or HTTPS URI.'
    }

    $resolvedFileName = $FileName
    if (-not $PSBoundParameters.ContainsKey('FileName')) {
        $escapedFileName = [IO.Path]::GetFileName($Uri.AbsolutePath)
        if ([string]::IsNullOrWhiteSpace($escapedFileName)) {
            throw 'FileName could not be determined from Uri.'
        }
        $resolvedFileName = [Uri]::UnescapeDataString($escapedFileName)
    }
    if (
        [IO.Path]::GetFileName($resolvedFileName) -cne $resolvedFileName -or
        $resolvedFileName.IndexOfAny([IO.Path]::GetInvalidFileNameChars()) -ge 0
    ) {
        throw "FileName must be a valid leaf file name: $resolvedFileName"
    }

    $fullDownloadDirectory = Resolve-WUPath -LiteralPath $DownloadDirectory -DenyMultiplePaths |
        ConvertTo-WUFullPath
    $targetPath = Join-Path -Path $fullDownloadDirectory -ChildPath $resolvedFileName
    $targetExists = Test-Path -LiteralPath $targetPath -PathType Leaf
    if ($targetExists -and -not $Force) {
        throw "The target file already exists. Use Force to replace it: $targetPath"
    }

    if (-not $PSCmdlet.ShouldProcess($targetPath, "Download from $($Uri.AbsoluteUri) with default browser")) {
        return
    }

    if ($targetExists) {
        Remove-Item -LiteralPath $targetPath -Force -ErrorAction Stop
    }
    $partialPaths = @("$targetPath.crdownload", "$targetPath.part")
    foreach ($partialPath in $partialPaths) {
        if (Test-Path -LiteralPath $partialPath) {
            Remove-Item -LiteralPath $partialPath -Force -ErrorAction Stop
        }
    }

    Start-Process -FilePath $Uri.AbsoluteUri -ErrorAction Stop | Out-Null
    Wait-WUBrowserDownload -TargetPath $targetPath -TimeoutSeconds $TimeoutSeconds
}
