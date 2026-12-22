function Remove-WUDirectoryEntry {
    [Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSUseShouldProcessForStateChangingFunctions', '', Justification = 'Clear-WUDirectory confirms each direct child before removing it.')]
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [IO.FileSystemInfo]$Item
    )

    if ($Item -is [IO.DirectoryInfo]) {
        if (-not ($Item.Attributes -band [IO.FileAttributes]::ReparsePoint)) {
            foreach ($child in $Item.EnumerateFileSystemInfos()) {
                Remove-WUDirectoryEntry -Item $child
            }
        }
        $Item.Delete()
        return
    }
    $Item.Delete()
}
