function Select-WUBoundParameter {
    [CmdletBinding()]
    [OutputType([hashtable])]
    param(
        [Parameter(Mandatory = $true)]
        [System.Collections.IDictionary]$BoundParameters,

        [Parameter(Mandatory = $true)]
        [ValidateNotNullOrEmpty()]
        [string[]]$Name
    )

    $selectedParameters = @{}
    $containsKeyMethod = $BoundParameters.PSObject.Methods['ContainsKey']

    foreach ($parameterName in $Name) {
        $containsParameter = if ($null -ne $containsKeyMethod) {
            $BoundParameters.ContainsKey($parameterName)
        } else {
            $BoundParameters.Contains($parameterName)
        }
        if ($containsParameter) {
            $selectedParameters[$parameterName] = $BoundParameters[$parameterName]
        }
    }

    return $selectedParameters
}
