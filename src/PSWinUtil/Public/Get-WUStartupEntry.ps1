function Get-WUStartupEntry {
    [CmdletBinding()]
    [OutputType('PSWinUtil.StartupEntry')]
    param(
        [Parameter()]
        [ValidateNotNullOrEmpty()]
        [string]$Name,

        [Parameter()]
        [ValidateSet('All', 'User', 'Machine')]
        [string[]]$Scope = 'All'
    )

    $scopePaths = [ordered]@{
        User = 'Registry::HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Run'
        Machine = 'Registry::HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Run'
    }
    $scopes = @($scopePaths.Keys)
    if ($Scope -notcontains 'All') {
        $scopes = @($Scope | Select-Object -Unique)
    }

    foreach ($targetScope in $scopes) {
        $registryPath = $scopePaths[$targetScope]
        if (-not (Test-Path -LiteralPath $registryPath -PathType Container)) {
            continue
        }

        $registryKey = Get-Item -LiteralPath $registryPath -ErrorAction Stop
        $valueNames = @($registryKey.GetValueNames() | Where-Object { -not [string]::IsNullOrEmpty($_) })
        if ($PSBoundParameters.ContainsKey('Name')) {
            $valueNames = @($valueNames | Where-Object { $_ -eq $Name })
        }

        foreach ($valueName in $valueNames) {
            [pscustomobject]@{
                PSTypeName = 'PSWinUtil.StartupEntry'
                Name = $valueName
                Scope = $targetScope
                CommandLine = $registryKey.GetValue(
                    $valueName,
                    $null,
                    [Microsoft.Win32.RegistryValueOptions]::DoNotExpandEnvironmentNames
                )
            }
        }
    }
}
