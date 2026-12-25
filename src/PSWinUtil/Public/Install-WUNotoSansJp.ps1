function Install-WUNotoSansJp {
    <#
    .SYNOPSIS
    Installs the Noto Sans JP variable font for the current user.

    .DESCRIPTION
    Downloads the Noto Sans JP TrueType font, a Japanese sans-serif (Gothic) typeface, from Google Fonts, checks its SHA-256 digest, and installs it for the current Windows user. The font is loaded into the current session, so most apps can use it without signing out. The font directory requires no elevation.

    .EXAMPLE
    Install-WUNotoSansJp

    Installs the Noto Sans JP font for the current user.

    .INPUTS
    None

    .OUTPUTS
    None
    #>
    [CmdletBinding(SupportsShouldProcess = $true)]
    param()

    if (-not $PSCmdlet.ShouldProcess('Noto Sans JP', 'Install the font for the current user')) {
        return
    }

    $fontParameters = @{
        Uri = 'https://raw.githubusercontent.com/google/fonts/295d98a7a0c17c68f1341eaeea354e7960ea70d3/ofl/notosansjp/NotoSansJP%5Bwght%5D.ttf'
        Sha256 = 'c2f3b4d463500a2ddcd3849cded1fceeb9fd6d1c32e6cbecd568453ba50fc68f'
        FontFile = @('NotoSansJP.ttf')
        DisplayName = @{ 'NotoSansJP.ttf' = 'Noto Sans JP' }
    }
    Install-WUUserFontPackage @fontParameters
}
