function Update-WUUserFontFile {
    [Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSUseShouldProcessForStateChangingFunctions', '', Justification = 'The calling public font command confirms before installing.')]
    [CmdletBinding()]
    param(
        [string]$Source,

        [string]$Destination,

        [switch]$Replace
    )

    # Windows keeps a font file open while the font is loaded in the session, so unload it before replacing the file.
    $unloaded = $Replace -and (Invoke-WUUserFontResource -Action Unload -Path $Destination)
    try {
        Move-Item -LiteralPath $Source -Destination $Destination -Force -Confirm:$false -ErrorAction Stop
    } catch {
        if ($unloaded) {
            [void](Invoke-WUUserFontResource -Action Load -Path $Destination)
        }

        throw
    }
}
