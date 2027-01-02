function Install-WULine {
    [CmdletBinding(SupportsShouldProcess = $true)]
    param()

    if (-not $PSCmdlet.ShouldProcess('LINE Desktop', 'Installs LINE Desktop from the Microsoft Store')) {
        return
    }

    $arguments = @('install', '--id', 'XPFCC4CD725961', '--exact', '--source', 'msstore', '--accept-source-agreements', '--accept-package-agreements')
    [void](Invoke-WUNativeCommand -Command 'winget.exe' -ArgumentList $arguments -WhatIf:$false -Confirm:$false -ErrorAction Stop)
}
