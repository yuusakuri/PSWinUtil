function Remove-WURegistryProperty {
    [CmdletBinding(SupportsShouldProcess = $true)]
    param(
        [Parameter(Mandatory = $true)]
        [ValidatePattern('^Registry::HKEY_(CURRENT_USER|LOCAL_MACHINE|CURRENT_CONFIG)\\.+')]
        [string]$Path,

        [Parameter(Mandatory = $true)]
        [AllowEmptyString()]
        [string]$Name
    )

    if ($null -eq (Get-WURegistryProperty -Path $Path -Name $Name)) {
        return
    }

    $propertyDescription = $Name
    if ($Name.Length -eq 0) {
        $propertyDescription = '(default)'
    }
    $targetDescription = "${Path}::$propertyDescription"
    if (-not $PSCmdlet.ShouldProcess($targetDescription, 'Remove registry property')) {
        return
    }

    if ($Name.Length -eq 0) {
        $registryKey = Open-WURegistryKeyForWrite -Path $Path
        try {
            $registryKey.DeleteValue('', $false)
        } finally {
            $registryKey.Dispose()
        }
    } else {
        Remove-ItemProperty -LiteralPath $Path -Name $Name -ErrorAction Stop
    }
}
