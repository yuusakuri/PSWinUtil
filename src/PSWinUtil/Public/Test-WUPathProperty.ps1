function Test-WUPathProperty {
    [CmdletBinding(DefaultParameterSetName = 'Path')]
    [OutputType([bool])]
    param(
        [Parameter(
            Mandatory = $true,
            ParameterSetName = 'Path',
            Position = 0,
            ValueFromPipeline = $true,
            ValueFromPipelineByPropertyName = $true
        )]
        [Alias('FullName')]
        [ValidateNotNullOrEmpty()]
        [SupportsWildcards()]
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
        [switch]$Leaf,

        [Parameter()]
        [switch]$Container
    )

    begin {
        if ($Leaf -and $Container) {
            throw 'Leaf and Container cannot be specified together.'
        }

        $isLiteralPath = $PSCmdlet.ParameterSetName -eq 'LiteralPath'
        $pathType = if ($Leaf) { 'Leaf' } elseif ($Container) { 'Container' } else { 'Any' }
    }

    process {
        $paths = if ($isLiteralPath) { $LiteralPath } else { $Path }

        foreach ($inputPath in $paths) {
            $targetPaths = @($inputPath)
            if (
                -not $isLiteralPath -and
                [System.Management.Automation.WildcardPattern]::ContainsWildcardCharacters($inputPath)
            ) {
                try {
                    $targetPaths = @(Resolve-WUPath -Path $inputPath -ErrorAction Stop)
                } catch [System.Management.Automation.ItemNotFoundException] {
                    $false
                    continue
                }
            }

            if ($targetPaths.Count -eq 0) {
                $false
                continue
            }

            foreach ($targetPath in $targetPaths) {
                if ($targetPath -is [System.Management.Automation.PathInfo]) {
                    $targetPath = $targetPath.Path
                }

                try {
                    $testPathParameters = @{
                        LiteralPath = $targetPath
                        PathType = $pathType
                        ErrorAction = 'Stop'
                    }
                    Test-Path @testPathParameters
                } catch {
                    $false
                }
            }
        }
    }
}
