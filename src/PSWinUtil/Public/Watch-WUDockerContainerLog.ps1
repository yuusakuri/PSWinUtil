function Watch-WUDockerContainerLog {
    <#
    .SYNOPSIS
    Follows logs from a Docker container.
    #>
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [ValidatePattern('^[a-zA-Z0-9][a-zA-Z0-9_.-]*$')]
        [string]$Container,

        [ValidateRange(0, 2147483647)]
        [int]$Tail = 100
    )

    Invoke-WUDockerCommand -ArgumentList @('container', 'logs', '--follow', '--tail', [string]$Tail, '--', $Container)
}
