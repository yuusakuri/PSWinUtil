function Expand-WUArchive {
    <#
    .SYNOPSIS
    Extracts an archive or selected entries from it.

    .DESCRIPTION
    Extracts an archive or selected entries from it.

    .PARAMETER LiteralPath
    Specifies a file system path without wildcard expansion.

    .PARAMETER Destination
    Specifies the destination path.

    .PARAMETER Recurse
    Also processes nested items.

    .PARAMETER EntryPath
    Selects entry paths inside the archive.

    .EXAMPLE
    Expand-WUArchive -LiteralPath '.\backup.zip'

    Extracts an archive or selected entries from it.
    #>
    [CmdletBinding(SupportsShouldProcess = $true)]
    [OutputType([IO.DirectoryInfo])]
    param(
        [Parameter(Mandatory = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$LiteralPath,

        [ValidateNotNullOrEmpty()]
        [string]$Destination,

        [switch]$Recurse,

        [ValidatePattern('^(?!-|@|[/\\]|[a-zA-Z]:)(?!.*(?:^|[/\\])\.\.(?:[/\\]|$)).+')]
        [string[]]$EntryPath = @()
    )

    $item = Get-Item -LiteralPath $LiteralPath -ErrorAction Stop
    $archives = @($item)
    if ($item.PSIsContainer) {
        if (-not $Recurse) {
            throw 'Use Recurse to extract archives from a directory.'
        }
        if ($EntryPath) {
            throw 'EntryPath requires a single archive file.'
        }
        $archives = @(Get-ChildItem -LiteralPath $item.FullName -File -Recurse -ErrorAction Stop | Where-Object {
                $_.Name -match '\.(zip|7z|rar|tar|tgz|tar\.gz|tar\.xz|tar\.bz2)$'
            })
    }
    foreach ($archive in $archives) {
        $name = $archive.Name -replace '(?i)\.(tar\.(gz|xz|bz2)|zip|7z|rar|tar|tgz)$', ''
        if ($name -eq $archive.Name -or [string]::IsNullOrEmpty($name)) {
            throw "Unsupported archive name: $($archive.Name)"
        }
        $directory = if ($Destination) { ConvertTo-WUFullPath -Path $Destination } else { $archive.DirectoryName }
        $separators = [char[]]@('/', '\')
        $sourceRoot = $item.FullName.TrimEnd($separators)
        if ($Destination -and $item.PSIsContainer -and $archive.DirectoryName.TrimEnd($separators) -ne $sourceRoot) {
            $relativeDirectory = $archive.DirectoryName.Substring($sourceRoot.Length).TrimStart($separators)
            $directory = Join-Path -Path $directory -ChildPath $relativeDirectory
        }
        if (-not $Destination -or $item.PSIsContainer) {
            $directory = Join-Path -Path $directory -ChildPath $name
        }
        if (-not $PSCmdlet.ShouldProcess($directory, "Extract $($archive.FullName)")) {
            continue
        }
        if (Test-Path -LiteralPath $directory) {
            throw "Choose a new extraction directory: $directory"
        }

        [void][IO.Directory]::CreateDirectory($directory)
        if ($archive.Name -match '(?i)\.(tar(\.(gz|xz|bz2))?|tgz)$') {
            $arguments = @('-xf', $archive.FullName, '-C', $directory, '--') + $EntryPath
            [void](Invoke-WUNativeCommand -Command 'tar.exe' -ArgumentList $arguments -WhatIf:$false -Confirm:$false -ErrorAction Stop)
        } else {
            $command = Get-WUSevenZipCommand
            $arguments = @('x', '-y', '-aos', '-spd', "-o$directory", '--', $archive.FullName) + $EntryPath
            [void](Invoke-WUNativeCommand -Command $command -ArgumentList $arguments -WhatIf:$false -Confirm:$false -ErrorAction Stop)
        }
        Get-Item -LiteralPath $directory
    }
}
