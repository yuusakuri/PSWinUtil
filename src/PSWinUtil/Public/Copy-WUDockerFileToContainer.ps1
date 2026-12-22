function Copy-WUDockerFileToContainer {
    <#
    .SYNOPSIS
    Copies a file to a Docker container.

    .DESCRIPTION
    Copies a file to a Docker container.

    .PARAMETER Container
    Specifies the container name or ID.

    .PARAMETER ContainerPath
    Specifies an absolute path inside the container.

    .PARAMETER LiteralPath
    Specifies a file system path without wildcard expansion.

    .EXAMPLE
    Copy-WUDockerFileToContainer -Container example -ContainerPath /tmp/example.txt -LiteralPath '.\example.txt'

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
