function Install-WUGmic {
    <#
    .SYNOPSIS
    Installs the G-MIC plug-in for GIMP.

    .DESCRIPTION
    Installs the G-MIC plug-in for GIMP.

    .EXAMPLE
    Install-WUGmic

    Installs the G-MIC plug-in for GIMP.
    #>
    [CmdletBinding(SupportsShouldProcess = $true)]
    param()

    if (-not $PSCmdlet.ShouldProcess('Gmic', 'Installs the G-MIC plug-in for GIMP')) {
        return
    }

    Install-WUWingetPackage -Id 'GreycLab.GMIC-Qt.GIMP' -WhatIf:$false -Confirm:$false -ErrorAction Stop
}
