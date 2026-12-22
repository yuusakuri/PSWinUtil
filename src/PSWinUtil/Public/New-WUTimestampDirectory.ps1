function New-WUTimestampDirectory {
    <#
    .SYNOPSIS
    Creates a directory named with the current local date and time.

    .DESCRIPTION
    Creates a directory named with the current local date and time.

    .PARAMETER LiteralPath
    Specifies a file system path without wildcard expansion.

    .EXAMPLE
    New-WUTimestampDirectory

    Creates a directory named with the current local date and time.
    #>
    [CmdletBinding(SupportsShouldProcess = $true)]
    [OutputType([IO.DirectoryInfo])]
    param(
        [ValidateNotNullOrEmpty()]
        [string]$LiteralPath = '.'
    )

    if (-not $PSCmdlet.ShouldProcess($LiteralPath, 'Creates a directory named with the current local date and time')) {
        return
    }

    $directory = ConvertTo-WUFullPath -Path $LiteralPath
    $name = (Get-Date).ToString('yyyyMMdd-HHmmss-fffffff', [Globalization.CultureInfo]::InvariantCulture)
    $path = Join-Path -Path $directory -ChildPath $name
    New-Item -Path $path -ItemType Directory -ErrorAction Stop
}
