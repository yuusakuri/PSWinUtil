function Start-WUAndroidAdbServer {
    [CmdletBinding(SupportsShouldProcess = $true)]
    param()

    if (-not $PSCmdlet.ShouldProcess('ADB server', 'Starts the Android Debug Bridge server')) {
        return
    }

    Invoke-WUAdbCommand -ArgumentList @('start-server')
}
