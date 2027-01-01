function Invoke-WUHttpFileDownload {
    [CmdletBinding(SupportsShouldProcess = $true)]
    [OutputType([string])]
    param(
        [Parameter(Mandatory = $true)]
        [ValidateNotNull()]
        [uri]$Uri,

        [Parameter(Mandatory = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$Path
    )

    if (-not $Uri.IsAbsoluteUri -or $Uri.Scheme -notin @('http', 'https')) {
        throw 'Uri must be an absolute HTTP or HTTPS URI.'
    }

    $fullPath = ConvertTo-WUFullPath -Path $Path
    $parentPath = Split-Path -Path $fullPath -Parent
    if (Test-Path -LiteralPath $fullPath -PathType Container) {
        throw "The download target must be a file path: $fullPath"
    }
    if (-not $PSCmdlet.ShouldProcess($fullPath, "Download from $($Uri.AbsoluteUri)")) {
        return
    }

    [System.IO.Directory]::CreateDirectory($parentPath) | Out-Null

    Add-Type -AssemblyName 'System.Net.Http' -ErrorAction Stop
    $clientVariable = Get-Variable -Name 'WUHttpClient' -Scope Script -ErrorAction Ignore
    if ($null -eq $clientVariable -or $null -eq $clientVariable.Value) {
        $script:WUHttpClient = [System.Net.Http.HttpClient]::new()
        $script:WUHttpClient.Timeout = [System.Threading.Timeout]::InfiniteTimeSpan
    }

    while ($true) {
        $savedLength = 0L
        if (Test-Path -LiteralPath $fullPath -PathType Leaf) {
            $savedLength = [System.IO.FileInfo]::new($fullPath).Length
        }

        $request = [System.Net.Http.HttpRequestMessage]::new(
            [System.Net.Http.HttpMethod]::Get,
            $Uri
        )
        if ($savedLength -gt 0) {
            $request.Headers.Range = [System.Net.Http.Headers.RangeHeaderValue]::new(
                $savedLength,
                $null
            )
        }

        $response = $null
        $responseStream = $null
        $fileStream = $null
        $attemptError = $null
        $completed = $false
        $progressStartLength = $savedLength
        try {
            $response = $script:WUHttpClient.SendAsync(
                $request,
                [System.Net.Http.HttpCompletionOption]::ResponseHeadersRead
            ).GetAwaiter().GetResult()
            $response.EnsureSuccessStatusCode() | Out-Null

            $layout = Get-WUHttpDownloadResponseLayout -Response $response -SavedLength $savedLength
            $fileMode = $layout.FileMode
            $expectedLength = $layout.ExpectedLength
            $progressStartLength = $layout.ProgressStartLength

            $responseStream = $response.Content.ReadAsStreamAsync().GetAwaiter().GetResult()
            $fileStream = [System.IO.FileStream]::new(
                $fullPath,
                $fileMode,
                [System.IO.FileAccess]::Write,
                [System.IO.FileShare]::None,
                81920,
                [System.IO.FileOptions]::SequentialScan
            )
            Copy-WUHttpContent -InputStream $responseStream -OutputStream $fileStream
            $fileStream.Flush()

            if ($null -ne $expectedLength -and $fileStream.Length -ne $expectedLength) {
                throw "The HTTP response ended after $($fileStream.Length) of $expectedLength bytes."
            }
            $completed = $true
        } catch {
            $attemptError = $_
        } finally {
            if ($null -ne $fileStream) {
                $fileStream.Dispose()
            }
            if ($null -ne $responseStream) {
                $responseStream.Dispose()
            }
            if ($null -ne $response) {
                $response.Dispose()
            }
            $request.Dispose()
        }

        if ($completed) {
            return $fullPath
        }

        $savedAfterAttempt = 0L
        if (Test-Path -LiteralPath $fullPath -PathType Leaf) {
            $savedAfterAttempt = [System.IO.FileInfo]::new($fullPath).Length
        }
        if ($savedAfterAttempt -gt $progressStartLength) {
            continue
        }
        throw $attemptError
    }
}
