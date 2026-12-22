function Remove-WUVisualStudioCodeUserData {
    <#
    .SYNOPSIS
    Removes the current user data directory for Visual Studio Code.

    .DESCRIPTION
    Removes the current user data directory for Visual Studio Code.

    .PARAMETER Insiders
    Uses Visual Studio Code Insiders.

    .EXAMPLE
    Remove-WUVisualStudioCodeUserData

    Removes the current user data directory for Visual Studio Code.
    #>
    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    param(
        [switch]$Insiders
    )

    if (-not $PSCmdlet.ShouldProcess($(if ($Insiders) { 'VS Code Insiders user data' } else { 'VS Code user data' }), 'Removes the current user data directory for Visual Studio Code')) {
        return
    }

    $product = if ($Insiders) { 'Code - Insiders' } else { 'Code' }
    $process = if ($Insiders) { 'Code - Insiders' } else { 'Code' }
    if (Get-Process -Name $process -ErrorAction SilentlyContinue) {
        throw "Close $product before removing its user data."
    }
    $directory = Join-Path -Path $env:APPDATA -ChildPath $product
    if (-not (Test-Path -LiteralPath $directory -PathType Container)) { return }
    $item = Get-Item -LiteralPath $directory -Force -ErrorAction Stop
    if ($item.Attributes -band [IO.FileAttributes]::ReparsePoint) {
        throw "The directory is a reparse point: $directory"
    }
    [IO.Directory]::Delete($directory, $true)
}
