function Test-WUArchive {
    [CmdletBinding()]
    [OutputType([bool])]
    param(
        [Parameter(Mandatory = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$LiteralPath
    )

    $file = Get-Item -LiteralPath $LiteralPath -ErrorAction Stop
    if ($file.PSIsContainer) {
        throw "Specify an archive file: $LiteralPath"
    }
    $result = Get-WUArchiveTestResult -LiteralPath $file.FullName
    Write-Verbose $result.Diagnostic
    $result.Valid
}
