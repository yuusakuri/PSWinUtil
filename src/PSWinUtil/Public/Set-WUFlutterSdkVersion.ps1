function Set-WUFlutterSdkVersion {
    <#
    .SYNOPSIS
    Selects an installed Flutter SDK by its directory.

    .DESCRIPTION
    Selects an installed Flutter SDK by its directory.

    .PARAMETER LiteralPath
    Specifies a file system path without wildcard expansion.

    .PARAMETER Scope
    Specifies where the setting is written.

    .EXAMPLE
    Set-WUFlutterSdkVersion -LiteralPath 'C:\SDKs\flutter'

    Selects an installed Flutter SDK by its directory.
    #>
    [CmdletBinding(SupportsShouldProcess = $true)]
    param(
        [Parameter(Mandatory = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$LiteralPath,

        [ValidateSet('Process', 'User')]
        [string[]]$Scope = @('Process', 'User')
    )

    if (-not $PSCmdlet.ShouldProcess($LiteralPath, 'Selects an installed Flutter SDK by its directory')) {
        return
    }

    $directory = Get-Item -LiteralPath $LiteralPath -ErrorAction Stop
    $bin = Join-Path -Path $directory.FullName -ChildPath 'bin'
    if (-not $directory.PSIsContainer -or -not (Test-Path -LiteralPath (Join-Path $bin 'flutter.bat') -PathType Leaf)) {
        throw "The directory does not contain a Flutter SDK installation: $LiteralPath"
    }
    Add-WUPathEnvironmentVariable -Path $bin -Scope $Scope -Prepend -Confirm:$false -ErrorAction Stop
}
