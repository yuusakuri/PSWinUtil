function Clear-WUDirectory {
    <#
    .SYNOPSIS
    Removes the contents of a directory.

    .DESCRIPTION
    Removes the contents of a directory.

    .PARAMETER LiteralPath
    Specifies a file system path without wildcard expansion.

    .EXAMPLE
    Clear-WUDirectory -LiteralPath '.\example.txt'

    Removes the contents of a directory.
    #>
    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    param(
        [Parameter(Mandatory = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$LiteralPath
    )

    $directory = Get-Item -LiteralPath $LiteralPath -Force -ErrorAction Stop
    if ($directory -isnot [IO.DirectoryInfo] -or ($directory.Attributes -band [IO.FileAttributes]::ReparsePoint) -or -not $directory.Parent) {
        throw 'Specify a directory that is neither a volume root nor a directory link.'
    }
    foreach ($entry in $directory.EnumerateFileSystemInfos()) {
        if ($PSCmdlet.ShouldProcess($entry.FullName, 'Remove directory entry')) {
            Remove-WUDirectoryEntry -Item $entry
        }
    }
}
