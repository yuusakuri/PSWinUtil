function Install-WUWindowsUpdate {
    <#
    .SYNOPSIS
    Installs the selected Windows update classification without restarting.

    .DESCRIPTION
    Installs the selected Windows update classification without restarting. Exclusive updates install individually. If a batch requires a restart, returns the installed and pending titles.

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
    $installed = [System.Collections.Generic.List[string]]::new()
    $rebootRequired = $false
    foreach ($batch in (Get-WUWindowsUpdateBatch -Update $updates)) {
        $installCollection = New-Object -ComObject Microsoft.Update.UpdateColl -ErrorAction Stop
        foreach ($update in $batch.Updates) {
            [void]$installCollection.Add($update)
        }
        $installer.Updates = $installCollection
        $result = $installer.Install()
        if ($result.ResultCode -ne 2) {
            $failures = @(0..($installCollection.Count - 1) | ForEach-Object {
                    $item = $result.GetUpdateResult($_)
                    if ($item.ResultCode -ne 2) {
                        "$($batch.Updates[$_].Title) (HRESULT $($item.HResult))"
                    }
                })
            throw "Windows Update install finished with result code $($result.ResultCode). $($failures -join '; ')"
        }
        foreach ($update in $batch.Updates) {
            $installed.Add($update.Title)
        }
        if ($result.RebootRequired) {
            $rebootRequired = $true
            break
        }
    }
    [pscustomobject]@{
        UpdateType = $UpdateType
        Title = $installed.ToArray()
        PendingTitle = @($updates | Select-Object -Skip $installed.Count | ForEach-Object Title)
        RebootRequired = $rebootRequired
    }
}
