function Get-WUAndroidDevice {
    [CmdletBinding()]
    [OutputType([string], [pscustomobject])]
    param(
        [switch]$Connected,

        [switch]$First
    )

    if ($First) {
        Get-WUConnectedAndroidDevice | Where-Object State -EQ 'device' | Select-Object -First 1
        return
    }
    if ($Connected) {
        Get-WUConnectedAndroidDevice
        return
    }

    Assert-WUCommand -Name 'avdmanager.bat'

    $result = Invoke-WUNativeCommand -Command 'avdmanager.bat' -ArgumentList @('list', 'device', '-c') -CaptureOutput -WhatIf:$false -ErrorAction Stop

    $result.StandardOutput | Split-WUNewLine | ForEach-Object { $_.Trim() } |
        Where-Object { -not [string]::IsNullOrWhiteSpace($_) }
}
