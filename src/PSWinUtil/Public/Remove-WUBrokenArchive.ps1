function Remove-WUBrokenArchive {
    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    param(
        [Parameter(Mandatory = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$LiteralPath
    )

    if (-not $PSCmdlet.ShouldProcess($LiteralPath, 'Removes an archive with confirmed integrity errors')) {
        return
    }

    $file = Get-Item -LiteralPath $LiteralPath -ErrorAction Stop
    if ($file.PSIsContainer) {
        throw "Specify an archive file: $LiteralPath"
    }
    $result = Get-WUArchiveTestResult -LiteralPath $file.FullName
    if ($result.Corrupt) {
        Remove-Item -LiteralPath $file.FullName -Confirm:$false -ErrorAction Stop
        return
    }
    if (-not $result.Valid) {
        throw "Could not establish archive corruption: $($result.Diagnostic)"
    }
}
