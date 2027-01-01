function Install-WULine {
    [CmdletBinding(SupportsShouldProcess = $true)]
    param()

    if (-not $PSCmdlet.ShouldProcess('LINE Desktop', 'Installs LINE Desktop from the Microsoft Store')) {
        return
    }

    Install-WUWingetPackage -Id 'XPFCC4CD725961' -Source 'msstore' -WhatIf:$false -Confirm:$false -ErrorAction Stop
}
