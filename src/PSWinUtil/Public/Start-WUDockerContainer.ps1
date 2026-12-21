function Start-WUDockerContainer {
    <#
    .SYNOPSIS
    Starts Docker containers.
    #>
    [CmdletBinding(SupportsShouldProcess = $true)]
    param(
        [Parameter(Mandatory = $true)]
        [ValidatePattern('^[a-zA-Z0-9][a-zA-Z0-9_.-]*$')]
        [string[]]$Container
    )

    if (-not $PSCmdlet.ShouldProcess(($Container -join ', '), 'Starts Docker containers')) {
        return
    }

    Invoke-WUDockerCommand -ArgumentList (@('container', 'start', '--') + $Container)
}
