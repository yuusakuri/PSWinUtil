function Set-WUExplorerHiddenFiles {
    [Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSUseSingularNouns', '', Justification = 'This name describes the Explorer setting.')]
    [CmdletBinding(SupportsShouldProcess = $true)]
    param(
        [Parameter(Mandatory = $true)]
        [bool]$Show
    )

    if (-not $PSCmdlet.ShouldProcess('File Explorer', 'Sets whether File Explorer displays hidden files')) {
        return
    }

    $value = if ($Show) { 1 } else { 2 }
    Set-WURegistryProperty -Path 'Registry::HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced' -Name 'Hidden' -Value $value -Type DWord -Confirm:$false -ErrorAction Stop
}
