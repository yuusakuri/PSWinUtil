function Remove-WUPathEnvironmentVariable {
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
        [string[]]$Scope = 'Process'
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
            $remainingPaths = @()
            $removedPath = $false

            foreach ($existingPath in $existingPaths) {
                $isMatch = @(
                    $paths |
                        Where-Object { Compare-WUPath -ReferencePath $existingPath -DifferencePath $_ -Scope $targetScope } |
                        Select-Object -First 1
                ).Count -gt 0

                if ($isMatch) {
                    $removedPath = $true
                }

                if (-not $isMatch) {
                    $remainingPaths += $existingPath
                }
            }

            if (-not $removedPath) {
                continue
            }

            $updatedValue = Join-WUPathEnvironmentVariable -Path $remainingPaths
            $setParameters = @{
                Name = 'Path'
                Value = $updatedValue
                Scope = $targetScope
            }
            Set-WUEnvironmentVariable @setParameters @shouldProcessParameters
        }
    }
}
