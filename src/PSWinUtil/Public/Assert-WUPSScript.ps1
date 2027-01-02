function Assert-WUPSScript {
    [CmdletBinding(DefaultParameterSetName = 'Script')]
    param(
        [Parameter(
            Mandatory = $true,
            ParameterSetName = 'Path',
            Position = 0,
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

        [Parameter(
            Mandatory = $true,
            ParameterSetName = 'Script',
            Position = 0,
            ValueFromPipeline = $true,
            ValueFromPipelineByPropertyName = $true
        )]
        [Alias('Command')]
        [AllowEmptyString()]
        [string[]]$Script
    )

    process {
        $testParameters = Select-WUBoundParameter -BoundParameters $PSBoundParameters -Name 'Path', 'LiteralPath', 'Script'
        $testParameters.Detailed = $true

        foreach ($result in @(Test-WUPSScript @testParameters)) {
            if (-not $result.IsValid) {
                $messages = @($result.Errors | ForEach-Object { $_.Message }) -join [Environment]::NewLine
                throw "PowerShell parser errors were found:$([Environment]::NewLine)$messages"
            }
        }
    }
}
