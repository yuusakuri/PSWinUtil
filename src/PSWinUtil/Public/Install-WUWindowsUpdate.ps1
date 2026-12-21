function Install-WUWindowsUpdate {
    <#
    .SYNOPSIS
    Installs the selected Windows update classification without restarting.

    .DESCRIPTION
    Installs the selected Windows update classification without restarting.

    .PARAMETER UpdateType
    Selects quality updates or a Windows 11 feature update.

    .EXAMPLE
    Install-WUWindowsUpdate

    Installs the selected Windows update classification without restarting.
    #>
    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [OutputType([pscustomobject])]
    param(
        [ValidateSet('QualityUpdate', 'FeatureUpdate')]
        [string]$UpdateType = 'QualityUpdate'
    )

    if (-not $PSCmdlet.ShouldProcess($UpdateType, 'Installs the selected Windows update classification without restarting')) {
        return
    }

    $identity = [Security.Principal.WindowsIdentity]::GetCurrent()
    try {
        $principal = [Security.Principal.WindowsPrincipal]::new($identity)
        if (-not $principal.IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)) {
            throw 'Run Install-WUWindowsUpdate in an elevated PowerShell session.'
        }
    } finally {
        $identity.Dispose()
    }
    $updates = @(Get-WUAvailableWindowsUpdate -UpdateType $UpdateType)
    if ($updates.Count -eq 0) { return }

    $collection = New-Object -ComObject Microsoft.Update.UpdateColl -ErrorAction Stop
    foreach ($update in $updates) {
        if (-not $update.EulaAccepted) { $update.AcceptEula() }
        [void]$collection.Add($update)
    }
    $session = New-Object -ComObject Microsoft.Update.Session -ErrorAction Stop
    $downloader = $session.CreateUpdateDownloader()
    $downloader.Updates = $collection
    $downloadResult = $downloader.Download()
    if ($downloadResult.ResultCode -ne 2) {
        throw "Windows Update download failed with result code $($downloadResult.ResultCode)."
    }
    $installer = $session.CreateUpdateInstaller()
    $installer.Updates = $collection
    $result = $installer.Install()
    if ($result.ResultCode -ne 2) {
        $failures = @(for ($index = 0; $index -lt $collection.Count; $index++) {
                $item = $result.GetUpdateResult($index)
                if ($item.ResultCode -ne 2) {
                    "$($updates[$index].Title) (HRESULT $($item.HResult))"
                }
            })
        throw "Windows Update install finished with result code $($result.ResultCode). $($failures -join '; ')"
    }
    [pscustomobject]@{
        UpdateType = $UpdateType
        Title = @($updates | ForEach-Object Title)
        RebootRequired = $result.RebootRequired
    }
}
