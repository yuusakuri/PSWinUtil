function Get-WUKeyboardRemapping {
    [CmdletBinding()]
    [OutputType('PSWinUtil.KeyboardRemapping')]
    param()

    $registryPath = 'Registry::HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\Keyboard Layout'
    $property = Get-WURegistryProperty -Path $registryPath -Name 'Scancode Map'
    if ($null -eq $property) {
        return
    }
    if ($property.Type -ne 'Binary') {
        throw 'The Scancode Map registry value must have the Binary type.'
    }

    foreach ($mapping in @(ConvertFrom-WUScancodeMap -Value ([byte[]]$property.Value))) {
        [pscustomobject]@{
            PSTypeName = 'PSWinUtil.KeyboardRemapping'
            SourceScanCode = $mapping.SourceScanCode
            DestinationScanCode = $mapping.DestinationScanCode
            RestartRequired = $true
        }
    }
}
