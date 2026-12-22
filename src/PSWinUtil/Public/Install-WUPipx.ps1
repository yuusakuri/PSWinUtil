function Install-WUPipx {
    <#
    .SYNOPSIS
    Installs pipx for an existing Python installation.

    .DESCRIPTION
    Installs pipx for an existing Python installation.

    .PARAMETER Python
    Specifies the Python launcher or executable.

    .PARAMETER SkipPathUpdate
    Skips adding the pipx binary directory to the user PATH.

    .EXAMPLE
    Install-WUPipx

    Installs pipx for an existing Python installation.
    #>
    [CmdletBinding(SupportsShouldProcess = $true)]
    param(
        [ValidateNotNullOrEmpty()]
        [string]$Python = 'py.exe',

        [switch]$SkipPathUpdate
    )

    if (-not $PSCmdlet.ShouldProcess('Pipx', 'Installs pipx for an existing Python installation')) {
        return
    }

    [void](Invoke-WUNativeCommand -Command $Python -ArgumentList @('-m', 'pip', 'install', '--user', '--upgrade', 'pipx') -WhatIf:$false -Confirm:$false -ErrorAction Stop)
    if (-not $SkipPathUpdate) {
        [void](Invoke-WUNativeCommand -Command $Python -ArgumentList @('-m', 'pipx', 'ensurepath') -WhatIf:$false -Confirm:$false -ErrorAction Stop)
        Update-WUProcessEnvironment
    }
}
