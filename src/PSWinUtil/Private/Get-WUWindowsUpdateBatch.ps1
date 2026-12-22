function Get-WUWindowsUpdateBatch {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [object[]]$Update
    )

    $batch = [System.Collections.Generic.List[object]]::new()
    foreach ($item in $Update) {
        if ($item.InstallationBehavior.Impact -ne 2) {
            $batch.Add($item)
            continue
        }

        if ($batch.Count -gt 0) {
            [pscustomobject]@{ Updates = $batch.ToArray() }
            $batch.Clear()
        }
        [pscustomobject]@{ Updates = @($item) }
    }
    if ($batch.Count -gt 0) {
        [pscustomobject]@{ Updates = $batch.ToArray() }
    }
}
