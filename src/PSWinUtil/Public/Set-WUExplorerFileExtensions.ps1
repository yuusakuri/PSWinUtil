function Set-WUExplorerFileExtensions {
    [Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSUseSingularNouns', '', Justification = 'This name describes the Explorer setting.')]
    [CmdletBinding(SupportsShouldProcess = $true)]
    param(
        [Parameter(Mandatory = $true)]
        [bool]$Show
    )

    if (-not $PSCmdlet.ShouldProcess('File Explorer', 'Sets whether File Explorer displays file extensions')) {
        return
    }

    $value = if ($Show) { 0 } else { 1 }
    Set-WURegistryProperty -Path 'Registry::HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced' -Name 'HideFileExt' -Value $value -Type DWord -Confirm:$false -ErrorAction Stop
}
