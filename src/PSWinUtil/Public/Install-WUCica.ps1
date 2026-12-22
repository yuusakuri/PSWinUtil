function Install-WUCica {
    <#
    .SYNOPSIS
    Installs Cica for the current Windows user.

    .EXAMPLE
    Install-WUCica

    .DESCRIPTION
    Installs Cica for the current Windows user.
    #>
    [CmdletBinding(SupportsShouldProcess = $true)]
    param()

    if (-not $PSCmdlet.ShouldProcess('Cica', 'Installs Cica for the current Windows user')) {
        return
    }

    Install-WUUserFontPackage -Uri 'https://github.com/miiton/Cica/releases/download/v5.0.3/Cica_v5.0.3.zip' -Sha256 'cbd1bcf1f3fd1ddbffe444369c76e42529add8538b25aeb75ab682d398b0506f' -FontFile @('Cica-Regular.ttf', 'Cica-Bold.ttf', 'Cica-RegularItalic.ttf', 'Cica-BoldItalic.ttf') -Archive
}
