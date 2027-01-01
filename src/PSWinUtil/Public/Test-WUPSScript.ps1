function Test-WUPSScript {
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
        [string[]]$Script,

        [Parameter()]
        [switch]$Detailed
    )

    process {
        $inputs = @($Script)
        $isFileInput = $PSCmdlet.ParameterSetName -ne 'Script'
        if ($isFileInput) {
            $resolveParameters = @{
                ParameterSetName = $PSCmdlet.ParameterSetName
                Path = $Path
                LiteralPath = $LiteralPath
            }
            $inputs = @(
                Resolve-WUPathFromParameterSet @resolveParameters |
                    ConvertTo-WUFullPath
            )
        }

        foreach ($inputValue in $inputs) {
            $tokens = $null
            $parseErrors = $null
            if ($isFileInput) {
                [System.Management.Automation.Language.Parser]::ParseFile(
                    $inputValue,
                    [ref]$tokens,
                    [ref]$parseErrors
                ) | Out-Null
            } else {
                [System.Management.Automation.Language.Parser]::ParseInput(
                    $inputValue,
                    [ref]$tokens,
                    [ref]$parseErrors
                ) | Out-Null
            }

            $isValid = @($parseErrors).Count -eq 0
            if ($Detailed) {
                [pscustomobject]@{
                    IsValid = $isValid
                    Input = $inputValue
                    Errors = @($parseErrors)
                }
            } else {
                $isValid
            }
        }
    }
}
