function Remove-WUDockerContainer {
    <#
    .SYNOPSIS
    Removes selected Docker containers.
    #>
    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    param(
        [Parameter(Mandatory = $true, ParameterSetName = 'Name')]
        [ValidatePattern('^[a-zA-Z0-9][a-zA-Z0-9_.-]*$')]
        [string[]]$Container,

        [Parameter(Mandatory = $true, ParameterSetName = 'All')]
        [switch]$All,

        [switch]$Force
    )

    $targets = @($Container)
    if ($All) {
        $targets = @(Invoke-WUDockerCommand -ArgumentList @('container', 'ls', '--all', '--quiet') -CaptureOutput | Split-WUNewLine |
                Where-Object { $_ })
    }
    if ($targets.Count -eq 0) {
        return
    }
    if (-not $PSCmdlet.ShouldProcess(($targets -join ', '), 'Remove Docker container')) {
        return
    }

    $arguments = @('container', 'rm')
    if ($Force) {
        $arguments += '--force'
    }
    Invoke-WUDockerCommand -ArgumentList ($arguments + '--' + $targets)
}
