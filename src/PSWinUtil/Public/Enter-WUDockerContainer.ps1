function Enter-WUDockerContainer {
    <#
    .SYNOPSIS
    Runs an interactive command in a Docker container.

    .DESCRIPTION
    Runs an interactive command in a Docker container.

    .PARAMETER Container
    Specifies the container name or ID.

    .PARAMETER Command
    Specifies the program and arguments to run.

    .EXAMPLE
    Enter-WUDockerContainer -Container example

    Runs an interactive command in a Docker container.
    #>
    [CmdletBinding(SupportsShouldProcess = $true)]
    param(
        [Parameter(Mandatory = $true)]
        [ValidatePattern('^[a-zA-Z0-9][a-zA-Z0-9_.-]*$')]
        [string]$Container,

        [ValidateNotNullOrEmpty()]
        [string[]]$Command = @('/bin/sh')
    )

    if (-not $PSCmdlet.ShouldProcess($Container, 'Runs an interactive command in a Docker container')) {
        return
    }

    Invoke-WUDockerCommand -ArgumentList (@('container', 'exec', '--interactive', '--tty', '--', $Container) + $Command)
}
