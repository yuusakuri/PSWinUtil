function Install-WUAltImeAhk {
    <#
    .SYNOPSIS
    Installs alt-ime-ahk and configures it to start after signing in.

    .DESCRIPTION
    Installs alt-ime-ahk and configures it to start after signing in.

    .PARAMETER Destination
    Specifies the destination path.

    .PARAMETER SkipStartup
    Keeps alt-ime-ahk out of the current user startup entries.

    .EXAMPLE
    Install-WUAltImeAhk

    Installs alt-ime-ahk and configures it to start after signing in.
    #>
    [CmdletBinding(SupportsShouldProcess = $true)]
    param(
        [ValidateNotNullOrEmpty()]
        [string]$Destination = (Join-Path -Path $env:LOCALAPPDATA -ChildPath 'Programs\alt-ime-ahk'),

        [switch]$SkipStartup
    )

    if (-not $PSCmdlet.ShouldProcess($Destination, 'Installs alt-ime-ahk and configures it to start after signing in')) {
        return
    }

    $directory = ConvertTo-WUFullPath -Path $Destination
    $tempDirectory = Join-Path -Path ([IO.Path]::GetTempPath()) -ChildPath ([guid]::NewGuid().ToString('N'))
    [void][IO.Directory]::CreateDirectory($tempDirectory)
    try {
        $archivePath = Join-Path -Path $tempDirectory -ChildPath 'alt-ime-ahk.zip'
        $uri = 'https://github.com/karakaram/alt-ime-ahk/releases/download/v0.4.6/alt-ime-ahk.zip'
        Invoke-WUHttpFileDownload -Uri $uri -Path $archivePath -Confirm:$false -ErrorAction Stop | Out-Null
        if ((Get-FileHash -LiteralPath $archivePath -Algorithm SHA256 -ErrorAction Stop).Hash -ine '3838551e8b9fb65504e8e9af3d9b38b147e9b5af2a651f65b92ba727a95634b2') {
            throw 'The alt-ime-ahk archive failed SHA-256 verification.'
        }
        Expand-Archive -LiteralPath $archivePath -DestinationPath $tempDirectory -ErrorAction Stop
        [void][IO.Directory]::CreateDirectory($directory)
        $file = Join-Path -Path $directory -ChildPath 'alt-ime-ahk.exe'
        Move-Item -LiteralPath (Join-Path $tempDirectory 'alt-ime-ahk.exe') -Destination $file -Force -Confirm:$false -ErrorAction Stop
        if (-not $SkipStartup) {
            Register-WUStartupEntry -Name 'alt-ime-ahk' -FilePath $file -Confirm:$false -ErrorAction Stop
        }
    } finally {
        Remove-Item -LiteralPath $tempDirectory -Recurse -Force -Confirm:$false -ErrorAction SilentlyContinue
    }
}
