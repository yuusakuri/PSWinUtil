function Resolve-WUPath {
    [CmdletBinding(DefaultParameterSetName = 'Path')]
    [OutputType([System.Management.Automation.PathInfo], [string])]
    param(
        [Parameter(
            Mandatory = $true,
            ParameterSetName = 'Path',
            Position = 0,
            ValueFromPipeline = $true,
            ValueFromPipelineByPropertyName = $true
        )]
        [SupportsWildcards()]
        [ValidateNotNullOrEmpty()]
        [string[]]$Path,

        [Parameter(
            Mandatory = $true,
            ParameterSetName = 'LiteralPath',
            ValueFromPipelineByPropertyName = $true
        )]
        [Alias('PSPath', 'LP')]
        [ValidateNotNullOrEmpty()]
        [string[]]$LiteralPath,

        [Parameter()]
        [switch]$Relative,

        [Parameter()]
        [System.Management.Automation.Credential()]
        [System.Management.Automation.PSCredential]$Credential,

        [Parameter()]
        [switch]$DenyMultiplePaths
    )

    begin {
        $pathParameterName = $PSCmdlet.ParameterSetName
        $resolveParameters = Select-WUBoundParameter -BoundParameters $PSBoundParameters -Name 'Relative', 'Credential'
        $pathsToResolve = [System.Collections.Generic.List[string]]::new()
    }

    process {
        $paths = if ($pathParameterName -eq 'LiteralPath') { $LiteralPath } else { $Path }

        if ($DenyMultiplePaths) {
            foreach ($inputPath in $paths) {
                $pathsToResolve.Add($inputPath)
            }
        } else {
            $resolveParameters[$pathParameterName] = $paths
            Resolve-Path @resolveParameters
        }
    }

    end {
        if (-not $DenyMultiplePaths) {
            return
        }

        $resolveParameters[$pathParameterName] = $pathsToResolve.ToArray()
        $resolveParameters['ErrorAction'] = 'Stop'
        $resolvedPaths = @(Resolve-Path @resolveParameters)

        if ($resolvedPaths.Count -eq 1) {
            ($resolvedPaths | Select-Object -First 1)
        } elseif ($resolvedPaths.Count -gt 1) {
            throw [System.ArgumentException]::new(
                'Path resolved to more than one result'
            )
        } else {
            throw [System.Management.Automation.ItemNotFoundException]::new()
        }
    }
}
