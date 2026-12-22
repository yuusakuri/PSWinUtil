function Install-WUPlantUml {
    <#
    .SYNOPSIS
    Installs a PlantUML jar and a Windows command wrapper.

    .DESCRIPTION
    Installs a PlantUML jar and a Windows command wrapper.

    .PARAMETER Destination
    Specifies the destination path.

    .EXAMPLE
    Install-WUPlantUml

    Installs a PlantUML jar and a Windows command wrapper.
    #>
    [CmdletBinding(SupportsShouldProcess = $true)]
    param(
        [ValidateNotNullOrEmpty()]
        [string]$Destination = (Join-Path -Path $env:LOCALAPPDATA -ChildPath 'Programs\PlantUML')
    )

    if (-not $PSCmdlet.ShouldProcess($Destination, 'Installs a PlantUML jar and a Windows command wrapper')) {
        return
    }

    Assert-WUCommand -Name 'java.exe'
    $directory = ConvertTo-WUFullPath -Path $Destination
    [void][IO.Directory]::CreateDirectory($directory)
    $temporaryPath = Join-Path -Path $directory -ChildPath ("plantuml-" + [guid]::NewGuid().ToString('N') + '.jar')
    try {
        Save-WUGitHubReleaseAsset -Repository 'plantuml/plantuml' -NamePattern '^plantuml-[0-9]+(?:\.[0-9]+)+\.jar$' -LiteralPath $temporaryPath
        Move-Item -LiteralPath $temporaryPath -Destination (Join-Path $directory 'plantuml.jar') -Force -Confirm:$false -ErrorAction Stop
        $wrapper = '@java.exe -jar "%~dp0plantuml.jar" %*' + [Environment]::NewLine
        [IO.File]::WriteAllText((Join-Path $directory 'plantuml.cmd'), $wrapper, [Text.Encoding]::ASCII)
        Add-WUPathEnvironmentVariable -Path $directory -Scope Process, User -Confirm:$false -ErrorAction Stop
    } finally {
        if (Test-Path -LiteralPath $temporaryPath) {
            Remove-Item -LiteralPath $temporaryPath -Confirm:$false -ErrorAction Stop
        }
    }
}
