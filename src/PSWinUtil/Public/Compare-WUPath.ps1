function Compare-WUPath {
    [CmdletBinding()]
    [OutputType([bool])]
    param(
        [Parameter(Mandatory = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$ReferencePath,

        [Parameter(Mandatory = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$DifferencePath,

        [Parameter()]
        [ValidateSet('Process', 'User', 'Machine')]
        [string]$Scope = 'Process'
    )

    $scopeName = $Scope
    $normalize = {
        param([string]$Value)

        $expandedValue = [PSWinUtil.EnvironmentVariableExpander]::Expand($Value.Trim(), $scopeName)
        $expandedValue = $expandedValue.Replace('/', '\')
        $isFullyQualified = $expandedValue -match '^(?:[A-Za-z]:[\\/]|\\\\)'
        $rootLength = 0
        if ($isFullyQualified -and $expandedValue -notmatch '%[^%]+%') {
            try {
                $expandedValue = [System.IO.Path]::GetFullPath($expandedValue)
                $rootLength = [System.IO.Path]::GetPathRoot($expandedValue).Length
            } catch {
                return $expandedValue.TrimEnd([char]'\')
            }
        }
        if ($expandedValue.Length -gt $rootLength) {
            $expandedValue = $expandedValue.TrimEnd([char]'\')
        }

        $expandedValue
    }

    $normalizedReferencePath = & $normalize $ReferencePath
    $normalizedDifferencePath = & $normalize $DifferencePath

    [string]::Equals(
        $normalizedReferencePath,
        $normalizedDifferencePath,
        [System.StringComparison]::OrdinalIgnoreCase
    )
}
