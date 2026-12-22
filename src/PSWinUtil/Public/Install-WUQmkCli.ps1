function Install-WUQmkCli {
    <#
    .SYNOPSIS
    Installs the Windows QMK MSYS environment and QMK CLI.

    .DESCRIPTION
    Installs the Windows QMK MSYS environment and QMK CLI.

    .EXAMPLE
    Install-WUQmkCli

    Installs the Windows QMK MSYS environment and QMK CLI.
    #>
    [CmdletBinding(SupportsShouldProcess = $true)]
    param()

    if (-not $PSCmdlet.ShouldProcess('QmkCli', 'Installs the Windows QMK MSYS environment and QMK CLI')) {
        return
    }

    $temporaryPath = Join-Path -Path ([IO.Path]::GetTempPath()) -ChildPath ("qmk-msys-" + [guid]::NewGuid().ToString('N') + '.exe')
    try {
        Save-WUGitHubReleaseAsset -Repository 'qmk/qmk_distro_msys' -NamePattern '^QMK_MSYS\.exe$' -LiteralPath $temporaryPath
        [void](Invoke-WUNativeCommand -Command $temporaryPath -WhatIf:$false -Confirm:$false -ErrorAction Stop)
    } finally {
        if (Test-Path -LiteralPath $temporaryPath) {
            Remove-Item -LiteralPath $temporaryPath -Confirm:$false -ErrorAction Stop
        }
    }
}
