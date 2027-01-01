function Install-WUNotoSerifJp {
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
