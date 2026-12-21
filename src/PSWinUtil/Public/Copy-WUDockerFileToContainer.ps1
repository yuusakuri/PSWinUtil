function Copy-WUDockerFileToContainer {
    <#
    .SYNOPSIS
    Copies a file to a Docker container.
    #>
    [CmdletBinding(SupportsShouldProcess = $true)]
    param(
        [Parameter(Mandatory = $true)]
        [ValidatePattern('^[a-zA-Z0-9][a-zA-Z0-9_.-]*$')]
        [string]$Container,

        [Parameter(Mandatory = $true)]
        [ValidatePattern('^/')]
        [string]$ContainerPath,

        [Parameter(Mandatory = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$LiteralPath
    )

    if (-not $PSCmdlet.ShouldProcess("$($Container):$ContainerPath", 'Copies a file to a Docker container')) {
        return
    }

    $localPath = ConvertTo-WUFullPath -Path $LiteralPath
    $remotePath = "$($Container):$ContainerPath"
    [void](Get-Item -LiteralPath $localPath -ErrorAction Stop)
    Invoke-WUDockerCommand -ArgumentList @('container', 'cp', '--', $localPath, $remotePath)
}
