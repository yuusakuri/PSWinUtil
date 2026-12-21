function Remove-WUDockerVolume {
    <#
    .SYNOPSIS
    Removes selected Docker volumes.

    .DESCRIPTION
    Removes selected Docker volumes.

    .PARAMETER Name
    Specifies the item name.

    .PARAMETER All
    Selects every applicable item.

    .EXAMPLE
    Remove-WUDockerVolume -Name example

    Removes selected Docker volumes.
    #>
    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    param(
        [Parameter(Mandatory = $true, ParameterSetName = 'Name')]
        [ValidatePattern('^[a-zA-Z0-9][a-zA-Z0-9_.-]*$')]
        [string[]]$Name,

        [Parameter(Mandatory = $true, ParameterSetName = 'All')]
        [switch]$All
    )

    $targets = @($Name)
    if ($All) {
        $targets = @(Invoke-WUDockerCommand -ArgumentList @('volume', 'ls', '--quiet') -CaptureOutput | Split-WUNewLine |
                Where-Object { $_ })
    }
    if ($targets.Count -eq 0) {
        return
    }
    if (-not $PSCmdlet.ShouldProcess(($targets -join ', '), 'Remove Docker volume')) {
        return
    }

    $arguments = @('volume', 'rm')
    Invoke-WUDockerCommand -ArgumentList ($arguments + '--' + $targets)
}
