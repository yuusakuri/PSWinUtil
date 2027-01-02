function Add-WUPathEnvironmentVariable {
    [Diagnostics.CodeAnalysis.SuppressMessageAttribute(
        'PSShouldProcess',
        '',
        Justification = 'Set-WUEnvironmentVariable evaluates ShouldProcess for the delegated change.'
    )]
    [CmdletBinding(SupportsShouldProcess = $true)]
    param(
        [Parameter(
            Mandatory = $true,
            Position = 0,
            ValueFromPipeline = $true,
            ValueFromPipelineByPropertyName = $true
        )]
        [ValidateNotNullOrEmpty()]
        [ValidateScript({ -not [string]::IsNullOrWhiteSpace($_) })]
        [string[]]$Path,

        [Parameter()]
        [ValidateSet('Process', 'User', 'Machine')]
        [string[]]$Scope = 'Process',

        [Parameter()]
        [switch]$Prepend
    )

    begin {
        $paths = @()
        $shouldProcessParameters = Select-WUBoundParameter -BoundParameters $PSBoundParameters -Name 'WhatIf', 'Confirm'
    }

    process {
        $paths += $Path
    }

    end {
        foreach ($targetScope in $Scope) {
            $currentValue = Get-WUEnvironmentVariable -Name 'Path' -Scope $targetScope -NoExpand
            $existingPaths = @(Split-WUPathEnvironmentVariable -Value $currentValue)
            $newPaths = @()

            foreach ($inputPath in $paths) {
                $trimmedPath = $inputPath.Trim()
                $isDuplicate = @(
                    @($existingPaths + $newPaths) |
                        Where-Object { Compare-WUPath -ReferencePath $_ -DifferencePath $trimmedPath -Scope $targetScope } |
                        Select-Object -First 1
                ).Count -gt 0

                if (-not $isDuplicate) {
                    $newPaths += $trimmedPath
                }
            }

            if ($newPaths.Count -eq 0) {
                continue
            }

            $updatedPaths = @($existingPaths + $newPaths)
            if ($Prepend) {
                $updatedPaths = @($newPaths + $existingPaths)
            }
            $updatedValue = Join-WUPathEnvironmentVariable -Path $updatedPaths

            $setParameters = @{
                Name = 'Path'
                Value = $updatedValue
                Scope = $targetScope
            }
            Set-WUEnvironmentVariable @setParameters @shouldProcessParameters
        }
    }
}
