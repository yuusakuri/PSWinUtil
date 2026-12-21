function Restart-WUAndroidAdbServer {
    <#
    .SYNOPSIS
    Restarts the Android Debug Bridge server.
    #>
    [CmdletBinding(SupportsShouldProcess = $true)]
    param()

    if (-not $PSCmdlet.ShouldProcess('ADB server', 'Restarts the Android Debug Bridge server')) {
        return
    }

    Invoke-WUAdbCommand -ArgumentList @('kill-server')
    Invoke-WUAdbCommand -ArgumentList @('start-server')
}
