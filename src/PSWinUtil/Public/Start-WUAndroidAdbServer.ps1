function Start-WUAndroidAdbServer {
    <#
    .SYNOPSIS
    Starts the Android Debug Bridge server.

    .DESCRIPTION
    Starts the Android Debug Bridge server.

    .EXAMPLE
    Start-WUAndroidAdbServer

    Starts the Android Debug Bridge server.
    #>
    [CmdletBinding(SupportsShouldProcess = $true)]
    param()

    if (-not $PSCmdlet.ShouldProcess('ADB server', 'Starts the Android Debug Bridge server')) {
        return
    }

    Invoke-WUAdbCommand -ArgumentList @('start-server')
}
