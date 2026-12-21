function Stop-WUDockerContainer {
    <#
    .SYNOPSIS
    Stops selected Docker containers.
    #>
    [CmdletBinding(SupportsShouldProcess = $true)]
    param(
        [Parameter(Mandatory = $true, ParameterSetName = 'Name')]
        [ValidatePattern('^[a-zA-Z0-9][a-zA-Z0-9_.-]*$')]
        [string[]]$Container,

        [Parameter(Mandatory = $true, ParameterSetName = 'All')]
        [switch]$All
    )

    $targets = @($Container)
    if ($All) {
        $targets = @(Invoke-WUDockerCommand -ArgumentList @('container', 'ls', '--quiet') -CaptureOutput | Split-WUNewLine |
                Where-Object { $_ })
    }
    if ($targets.Count -eq 0) {
        return
    }
    if (-not $PSCmdlet.ShouldProcess(($targets -join ', '), 'Stop Docker container')) {
        return
    }

    $arguments = @('container', 'stop')
    Invoke-WUDockerCommand -ArgumentList ($arguments + '--' + $targets)
}
