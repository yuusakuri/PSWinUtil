function Test-WUNewWindowsFeatureUpdate {
    <#
    .SYNOPSIS
    Checks whether Windows Update offers a Windows 11 feature update.

    .DESCRIPTION
    Checks whether Windows Update offers a Windows 11 feature update.

    .EXAMPLE
    Test-WUNewWindowsFeatureUpdate

    Checks whether Windows Update offers a Windows 11 feature update.
    #>
    [CmdletBinding()]
    [OutputType([bool])]
    param()

    @(Get-WUAvailableWindowsUpdate -UpdateType FeatureUpdate).Count -gt 0
}
