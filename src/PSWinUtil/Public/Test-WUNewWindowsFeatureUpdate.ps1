function Test-WUNewWindowsFeatureUpdate {
    [CmdletBinding()]
    [OutputType([bool])]
    param()

    @(Get-WUAvailableWindowsUpdate -UpdateType FeatureUpdate).Count -gt 0
}
