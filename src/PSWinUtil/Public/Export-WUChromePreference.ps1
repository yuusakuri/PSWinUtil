function Export-WUChromePreference {
    [CmdletBinding(SupportsShouldProcess = $true)]
    [OutputType([IO.FileInfo])]
    param(
        [Parameter(Mandatory = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$ProfilePath,

        [ValidateNotNullOrEmpty()]
        [string]$Destination = '.\preferences.json',

        [switch]$Force
    )

    if (-not $PSCmdlet.ShouldProcess($Destination, 'Exports Chrome preferences from a profile directory')) {
        return
    }

    $chromeProfile = Get-Item -LiteralPath $ProfilePath -ErrorAction Stop
    $source = Join-Path -Path $chromeProfile.FullName -ChildPath 'Preferences'
    $target = ConvertTo-WUFullPath -Path $Destination
    if (-not $Force -and (Test-Path -LiteralPath $target)) {
        throw "The export file already exists: $target"
    }
    Copy-Item -LiteralPath $source -Destination $target -Force:$Force -Confirm:$false -ErrorAction Stop
    Get-Item -LiteralPath $target
}
