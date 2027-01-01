function Get-WURubyVersion {
    [CmdletBinding()]
    [OutputType([string])]
    param(
        [ValidateNotNullOrEmpty()]
        [string]$PackageId = 'RubyInstallerTeam.RubyWithDevKit.4.0',

        [switch]$Latest
    )

    Get-WUWingetVersion -Id $PackageId -Latest:$Latest
}
