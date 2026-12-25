function Install-WUAndroidCli {
    <#
    .SYNOPSIS
    Installs the Android CLI on Windows.

    .DESCRIPTION
    Installs Android CLI when android.exe is unavailable, refreshes the current process environment, and verifies that the command is available. Android SDK components are installed separately.

    .EXAMPLE
    Install-WUAndroidCli

    Installs Android CLI if it is missing.

    .INPUTS
    None

    .OUTPUTS
    None
    #>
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
