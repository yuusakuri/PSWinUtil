function Get-WUAndroidEmulator {
    [CmdletBinding()]
    [OutputType([string])]
    param()

    Assert-WUCommand -Name 'emulator.exe'

    $result = Invoke-WUNativeCommand -Command 'emulator.exe' -ArgumentList @('-list-avds') -CaptureOutput -WhatIf:$false -ErrorAction Stop

    $avdNames = @(
        $result.StandardOutput | Split-WUNewLine |
            ForEach-Object { $_.Trim() } |
            Where-Object { -not [string]::IsNullOrWhiteSpace($_) }
    )
    $avdNames
}
