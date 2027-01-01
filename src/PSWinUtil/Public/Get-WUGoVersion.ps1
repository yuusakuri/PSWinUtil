function Get-WUGoVersion {
    [CmdletBinding()]
    [OutputType([string])]
    param(
        [ValidateNotNullOrEmpty()]
        [string]$PackageId = 'GoLang.Go',

        [switch]$Latest
    )

    Get-WUWingetVersion -Id $PackageId -Latest:$Latest
}
