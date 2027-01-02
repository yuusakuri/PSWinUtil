function Resolve-WUPathFromParameterSet {
    [CmdletBinding()]
    [OutputType([System.Management.Automation.PathInfo], [string])]
    param(
        [Parameter(Mandatory = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$ParameterSetName,

        [Parameter()]
        [SupportsWildcards()]
        [string[]]$Path,

        [Parameter()]
        [Alias('PSPath', 'LP')]
        [string[]]$LiteralPath,

        [Parameter()]
        [ValidateNotNullOrEmpty()]
        [string[]]$PathSetName = 'Path',

        [Parameter()]
        [ValidateNotNullOrEmpty()]
        [string[]]$LiteralPathSetName = 'LiteralPath',

        [Parameter()]
        [switch]$Relative,

        [Parameter()]
        [System.Management.Automation.Credential()]
        [System.Management.Automation.PSCredential]$Credential,

        [Parameter()]
        [switch]$DenyMultiplePaths
    )

    $isPath = $PathSetName -contains $ParameterSetName
    $isLiteralPath = $LiteralPathSetName -contains $ParameterSetName
    if ($isPath -and $isLiteralPath) {
        throw "Parameter set '$ParameterSetName' cannot select both Path and LiteralPath."
    }
    if (-not $isPath -and -not $isLiteralPath) {
        throw "Parameter set '$ParameterSetName' is not supported."
    }

    $pathParameterName = if ($isLiteralPath) { 'LiteralPath' } else { 'Path' }
    $paths = if ($isLiteralPath) { $LiteralPath } else { $Path }
    $invalidPaths = @($paths | Where-Object { [string]::IsNullOrEmpty($_) })
    if (@($paths).Count -eq 0 -or $invalidPaths.Count -gt 0) {
        throw "Parameter set '$ParameterSetName' does not contain a valid $pathParameterName value."
    }

    $resolveParameters = Select-WUBoundParameter -BoundParameters $PSBoundParameters -Name 'Relative', 'Credential', 'DenyMultiplePaths'
    $resolveParameters[$pathParameterName] = $paths
    Resolve-WUPath @resolveParameters
}
