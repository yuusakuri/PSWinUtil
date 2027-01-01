function Get-WUDockerContainer {
    [CmdletBinding()]
    param(
        [switch]$All
    )

    $arguments = @('container', 'ls', '--format', '{{json .}}')
    if ($All) {
        $arguments += '--all'
    }
    Invoke-WUDockerCommand -ArgumentList $arguments -CaptureOutput | Split-WUNewLine |
        Where-Object { $_ } | ForEach-Object { ConvertFrom-Json -InputObject $_ }
}
