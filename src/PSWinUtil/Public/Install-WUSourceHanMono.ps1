function Install-WUSourceHanMono {
    <#
    .SYNOPSIS
    Installs the Source Han Mono font collection for the current Windows user.

    .EXAMPLE
    Install-WUSourceHanMono

    .DESCRIPTION
    Installs the Source Han Mono font collection for the current Windows user.
    #>
    [CmdletBinding(SupportsShouldProcess = $true)]
    param()

    if (-not $PSCmdlet.ShouldProcess('SourceHanMono', 'Installs the Source Han Mono font collection for the current Windows user')) {
        return
    }

    Install-WUUserFontPackage -Uri 'https://github.com/adobe-fonts/source-han-mono/releases/download/1.002/SourceHanMono.ttc' -Sha256 '0c192448de90848f11eb8336876883a9a36dc65b8965e489600cfcc7a67358c1' -FontFile @('SourceHanMono.ttc')
}
