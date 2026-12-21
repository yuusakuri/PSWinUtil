function Stop-WUAndroidAdbServer {
    <#
    .SYNOPSIS
    Stops the Android Debug Bridge server.
    #>
    [CmdletBinding(SupportsShouldProcess = $true)]
    param()

    if (-not $PSCmdlet.ShouldProcess('ADB server', 'Stops the Android Debug Bridge server')) {
        return
    }

    Invoke-WUAdbCommand -ArgumentList @('kill-server')
}
