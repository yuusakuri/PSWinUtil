function Update-WUProcessEnvironment {
    [CmdletBinding(SupportsShouldProcess = $true)]
    param()

    $environmentValues = @{}
    $pathValues = @()
    foreach ($targetScope in @('Machine', 'User')) {
        $registryPath = if ($targetScope -eq 'User') {
            'Environment'
        } else {
            'SYSTEM\CurrentControlSet\Control\Session Manager\Environment'
        }
        $baseKey = if ($targetScope -eq 'User') {
            [Microsoft.Win32.Registry]::CurrentUser
        } else {
            [Microsoft.Win32.Registry]::LocalMachine
        }
        $registryKey = $baseKey.OpenSubKey($registryPath, $false)
        if ($null -eq $registryKey) {
            continue
        }
        try {
            $environmentNames = $registryKey.GetValueNames()
        } finally {
            $registryKey.Dispose()
        }
        foreach ($environmentName in $environmentNames) {
            $value = Get-WUEnvironmentVariable -Name $environmentName -Scope $targetScope
            if ($environmentName -ine 'Path') {
                $environmentValues[$environmentName] = $value
                continue
            }
            if (-not [string]::IsNullOrEmpty($value)) {
                $pathValues += $value
            }
        }
    }
    $environmentValues['Path'] = $pathValues -join ';'

    $processTarget = [System.EnvironmentVariableTarget]::Process
    $changes = @()
    foreach ($environmentName in @($environmentValues.Keys | Sort-Object)) {
        $currentValue = [System.Environment]::GetEnvironmentVariable($environmentName, $processTarget)
        $updatedValue = $environmentValues[$environmentName]
        if ($currentValue -cne $updatedValue) {
            $changes += [pscustomobject]@{
                Name = $environmentName
                Value = $updatedValue
            }
        }
    }

    if ($changes.Count -eq 0) {
        return
    }

    $targetDescription = 'current PowerShell process environment'
    $actionDescription = 'Update from Machine and User environment variables'
    if (-not $PSCmdlet.ShouldProcess($targetDescription, $actionDescription)) {
        return
    }

    foreach ($change in $changes) {
        [System.Environment]::SetEnvironmentVariable(
            $change.Name,
            $change.Value,
            $processTarget
        )
    }
}
