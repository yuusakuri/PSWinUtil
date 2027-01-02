function Assert-WUPathProperty {
    [CmdletBinding(DefaultParameterSetName = 'Path')]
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
        [switch]$Container,

        [Parameter()]
        [switch]$AllowNonExisting
    )

    begin {
        if ($Leaf -and $Container) {
            throw 'Leaf and Container cannot be specified together.'
        }

        $pathParameterName = $PSCmdlet.ParameterSetName
        $testArguments = Select-WUBoundParameter -BoundParameters $PSBoundParameters -Name 'Leaf', 'Container'
    }

    process {
        $paths = if ($pathParameterName -eq 'LiteralPath') { $LiteralPath } else { $Path }

        foreach ($inputPath in $paths) {
            if ($AllowNonExisting) {
                $existenceArguments = @{
                    ErrorAction = 'Stop'
                }
                $existenceArguments[$pathParameterName] = $inputPath
                if (-not (Test-Path @existenceArguments)) {
                    continue
                }
            }

            $testArguments[$pathParameterName] = $inputPath
            $results = @(Test-WUPathProperty @testArguments)
            if ($results -contains $false) {
                throw "The path does not match the required properties: $inputPath"
            }
        }
    }
}
