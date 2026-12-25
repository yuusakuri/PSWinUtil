function Install-WUNotoSerifJp {
    <#
    .SYNOPSIS
    Installs the Noto Serif JP variable font for the current user.

    .DESCRIPTION
    Downloads the Noto Serif JP TrueType font, a Japanese serif (Mincho) typeface, from Google Fonts, checks its SHA-256 digest, and installs it for the current Windows user. The font is loaded into the current session, so most apps can use it without signing out. The font directory requires no elevation.

    .EXAMPLE
    Install-WUNotoSerifJp

    Installs the Noto Serif JP font for the current user.

    .INPUTS
    None

    .OUTPUTS
    None
    #>
    [CmdletBinding(SupportsShouldProcess = $true)]
    param()

    if (-not $PSCmdlet.ShouldProcess('Noto Serif JP', 'Install the font for the current user')) {
        return
    }

    $fontParameters = @{
        Uri = 'https://raw.githubusercontent.com/google/fonts/295d98a7a0c17c68f1341eaeea354e7960ea70d3/ofl/notoserifjp/NotoSerifJP%5Bwght%5D.ttf'
        Sha256 = '4c6b4670b73d0843c7b2d30b9e2fbcfa596aef6fd3937f894929ab0b8d659d1e'
        FontFile = @('NotoSerifJP.ttf')
        DisplayName = @{ 'NotoSerifJP.ttf' = 'Noto Serif JP' }
    }
    Install-WUUserFontPackage @fontParameters
}
