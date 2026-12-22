function Test-WUArchive {
    <#
    .SYNOPSIS
    Tests the integrity of an archive file.

    .DESCRIPTION
    Tests the integrity of an archive file.

    .PARAMETER LiteralPath
    Specifies a file system path without wildcard expansion.

    .EXAMPLE
    Test-WUArchive -LiteralPath '.\backup.zip'

    Tests the integrity of an archive file.
    #>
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
