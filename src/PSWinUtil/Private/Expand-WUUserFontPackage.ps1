function Expand-WUUserFontPackage {
    [Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSUseShouldProcessForStateChangingFunctions', '', Justification = 'The calling installer confirms before extracting the fonts.')]
    [CmdletBinding()]
    param(
        [string]$ArchivePath,

        [string]$LiteralPath,

        [string[]]$FontFile
    )

    Add-Type -AssemblyName System.IO.Compression.FileSystem -ErrorAction Stop
    $zip = [IO.Compression.ZipFile]::OpenRead($ArchivePath)
    try {
        foreach ($name in $FontFile) {
            $entry = @($zip.Entries | Where-Object Name -CEQ $name)
            if ($entry.Count -ne 1) {
                throw "The expected font file was not found exactly once: $name"
            }
            $staged = Join-Path -Path $LiteralPath -ChildPath $name
            [IO.Compression.ZipFileExtensions]::ExtractToFile($entry[0], $staged)
        }
    } finally {
        $zip.Dispose()
    }
}
