function Set-WUKeyboardRemapping {
    [Diagnostics.CodeAnalysis.SuppressMessageAttribute(
        'PSShouldProcess',
        '',
        Justification = 'Set-WURegistryProperty evaluates ShouldProcess for the delegated change.'
    )]
    [CmdletBinding(SupportsShouldProcess = $true)]
    [OutputType('PSWinUtil.KeyboardRemapping')]
    param(
        [Parameter(Mandatory = $true)]
        [ValidateRange(1, 65535)]
        [uint16]$SourceScanCode,

        [Parameter(Mandatory = $true)]
        [uint16]$DestinationScanCode,

        [Parameter()]
        [switch]$PassThru
    )

    $registryPath = 'Registry::HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\Keyboard Layout'
    $property = Get-WURegistryProperty -Path $registryPath -Name 'Scancode Map'
    $mappings = @()
    if ($null -ne $property) {
        if ($property.Type -ne 'Binary') {
            throw 'The Scancode Map registry value must have the Binary type.'
        }
        $mappings = @(ConvertFrom-WUScancodeMap -Value ([byte[]]$property.Value))
    }

    $existingMapping = @($mappings | Where-Object { $_.SourceScanCode -eq $SourceScanCode })
    if ($existingMapping.Count -eq 0) {
        $mappings += [pscustomobject]@{
            SourceScanCode = $SourceScanCode
            DestinationScanCode = $DestinationScanCode
        }
    } else {
        $firstExistingMapping = $existingMapping | Select-Object -First 1
        $firstExistingMapping.DestinationScanCode = $DestinationScanCode
    }

    $value = ConvertTo-WUScancodeMap -Mapping $mappings
    $shouldProcessParameters = Select-WUBoundParameter -BoundParameters $PSBoundParameters -Name 'WhatIf', 'Confirm'
    $setParameters = @{
        Path = $registryPath
        Name = 'Scancode Map'
        Value = $value
        Type = 'Binary'
    }
    Set-WURegistryProperty @setParameters @shouldProcessParameters

    if ($PassThru) {
        Get-WUKeyboardRemapping | Where-Object { $_.SourceScanCode -eq $SourceScanCode }
    }
}
