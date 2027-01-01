function Restart-WUAndroidAdbServer {
    [CmdletBinding(SupportsShouldProcess = $true)]
    param()

    if (-not $PSCmdlet.ShouldProcess('ADB server', 'Restarts the Android Debug Bridge server')) {
        return
    }

    Invoke-WUAdbCommand -ArgumentList @('kill-server')
    Invoke-WUAdbCommand -ArgumentList @('start-server')
}
