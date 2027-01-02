function Install-WUAndroidCli {
    [CmdletBinding(SupportsShouldProcess = $true)]
    param()

    if (Test-WUCommand -Name 'android.exe') {
        return
    }

    if (-not $PSCmdlet.ShouldProcess('Google.AndroidCLI', 'Install Android CLI')) {
        return
    }

    Install-WUWingetPackage -Id 'Google.AndroidCLI' -WhatIf:$false -Confirm:$false -ErrorAction Stop
    Update-WUProcessEnvironment
    Assert-WUCommand -Name 'android.exe'
}
