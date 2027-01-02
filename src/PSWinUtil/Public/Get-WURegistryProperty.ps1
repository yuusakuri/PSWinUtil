function Get-WURegistryProperty {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [ValidatePattern('^Registry::HKEY_(CURRENT_USER|LOCAL_MACHINE|CURRENT_CONFIG)\\.+')]
        [string]$Path,

        [Parameter(Mandatory = $true)]
        [AllowEmptyString()]
        [string]$Name
    )

    if (-not (Test-Path -LiteralPath $Path -PathType Container)) {
        return
    }

    $registryKey = Get-Item -LiteralPath $Path -ErrorAction Stop
    if ($Name -notin @($registryKey.GetValueNames())) {
        return
    }

    [pscustomobject]@{
        PSTypeName = 'PSWinUtil.RegistryProperty'
        Path = $Path
        Name = $Name
        Value = $registryKey.GetValue(
            $Name,
            $null,
            [Microsoft.Win32.RegistryValueOptions]::DoNotExpandEnvironmentNames
        )
        Type = $registryKey.GetValueKind($Name).ToString()
    }
}
