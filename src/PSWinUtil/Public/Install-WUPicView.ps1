function Install-WUPicView {
    <#
    .SYNOPSIS
    Installs the PicView image viewer.

    .DESCRIPTION
    Installs the PicView image viewer.

    .EXAMPLE
    Install-WUPicView

    Installs the PicView image viewer.
    #>
    [CmdletBinding(SupportsShouldProcess = $true)]
    param()

    if (-not $PSCmdlet.ShouldProcess('PicView', 'Installs the PicView image viewer')) {
        return
    }

    Install-WUWingetPackage -Id 'Ruben2776.PicView' -WhatIf:$false -Confirm:$false -ErrorAction Stop
}
