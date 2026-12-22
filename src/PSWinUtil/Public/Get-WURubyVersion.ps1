function Get-WURubyVersion {
    <#
    .SYNOPSIS
    Lists installable versions of RubyInstaller with Devkit.

    .DESCRIPTION
    Lists installable versions of RubyInstaller with Devkit.

    .PARAMETER PackageId
    Specifies the official WinGet package identifier for the desired release line.

    .PARAMETER Latest
    Selects the latest available stable version or the current commit, depending on the command.

    .EXAMPLE
    Get-WURubyVersion

    Lists installable versions of RubyInstaller with Devkit.
    #>
    [CmdletBinding()]
    [OutputType([string])]
    param(
        [ValidateNotNullOrEmpty()]
        [string]$PackageId = 'RubyInstallerTeam.RubyWithDevKit.4.0',

        [switch]$Latest
    )

    Get-WUWingetVersion -Id $PackageId -Latest:$Latest
}
