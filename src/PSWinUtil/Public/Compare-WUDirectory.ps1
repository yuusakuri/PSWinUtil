function Compare-WUDirectory {
    <#
    .SYNOPSIS
    Compares relative file paths and content in two directories.

    .DESCRIPTION
    Compares relative file paths and content in two directories.

    .PARAMETER Source
    Specifies the source directory.

    .PARAMETER Destination
    Specifies the destination path.

    .EXAMPLE
    Compare-WUDirectory -Source '.\before' -Destination '.\after'

    Compares relative file paths and content in two directories.
    #>
    [CmdletBinding()]
    [OutputType([pscustomobject])]
    param(
        [Parameter(Mandatory = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$Source,

        [Parameter(Mandatory = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$Destination
    )

    $reference = Get-Item -LiteralPath $Source -ErrorAction Stop
    $difference = Get-Item -LiteralPath $Destination -ErrorAction Stop
    foreach ($directory in @($reference, $difference)) {
        if ($directory -isnot [IO.DirectoryInfo]) {
            throw "Specify directories for comparison: $($directory.FullName)"
        }
    }
    $referencePaths = @{}
    $differencePaths = @{}
    foreach ($file in (Get-ChildItem -LiteralPath $reference.FullName -File -Force -Recurse -ErrorAction Stop)) {
        $referencePaths[$file.FullName.Substring($reference.FullName.Length).TrimStart([char[]]@('/', '\'))] = $file
    }
    foreach ($file in (Get-ChildItem -LiteralPath $difference.FullName -File -Force -Recurse -ErrorAction Stop)) {
        $differencePaths[$file.FullName.Substring($difference.FullName.Length).TrimStart([char[]]@('/', '\'))] = $file
    }
    $paths = @($referencePaths.Keys) + @($differencePaths.Keys) | Sort-Object -Unique
    foreach ($relativePath in $paths) {
        $referenceFile = $referencePaths[$relativePath]
        $differenceFile = $differencePaths[$relativePath]
        $status = if (-not $referenceFile) { 'Added' } elseif (-not $differenceFile) { 'Removed' } elseif (
            $referenceFile.Length -ne $differenceFile.Length -or
            (Get-FileHash -LiteralPath $referenceFile.FullName -ErrorAction Stop).Hash -ne
            (Get-FileHash -LiteralPath $differenceFile.FullName -ErrorAction Stop).Hash
        ) { 'Changed' }
        if ($status) {
            [pscustomobject]@{ RelativePath = $relativePath; Status = $status }
        }
    }
}
