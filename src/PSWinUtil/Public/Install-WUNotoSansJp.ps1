function Install-WUNotoSansJp {
    <#
    .SYNOPSIS
    Installs the Noto Sans JP variable font for the current user.

    .DESCRIPTION
    Downloads the Noto Sans JP TrueType font from Google Fonts, checks its SHA-256 digest, and registers it for the current Windows user. The font directory requires no elevation. Apps may need to be restarted, or the user may need to sign out and sign back in, to see the font.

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

    $fontDirectory = Join-Path -Path $env:LOCALAPPDATA -ChildPath 'Microsoft\Windows\Fonts'
    $fontPath = Join-Path -Path $fontDirectory -ChildPath 'NotoSansJP.ttf'
    $expectedHash = 'c2f3b4d463500a2ddcd3849cded1fceeb9fd6d1c32e6cbecd568453ba50fc68f'
    if (-not $PSCmdlet.ShouldProcess($fontPath, 'Install Noto Sans JP for the current user')) {
        return
    }

    if (-not (Test-Path -LiteralPath $fontPath -PathType Leaf)) {
        $temporaryFont = Join-Path -Path $fontDirectory -ChildPath "$([guid]::NewGuid()).ttf"
        try {
            $downloadParameters = @{
                Uri = 'https://raw.githubusercontent.com/google/fonts/295d98a7a0c17c68f1341eaeea354e7960ea70d3/ofl/notosansjp/NotoSansJP%5Bwght%5D.ttf'
                Path = $temporaryFont
                Confirm = $false
                ErrorAction = 'Stop'
            }
            Invoke-WUHttpFileDownload @downloadParameters | Out-Null
            if ((Get-FileHash -LiteralPath $temporaryFont -Algorithm SHA256 -ErrorAction Stop).Hash -ne $expectedHash) {
                throw 'The Noto Sans JP download did not match the expected SHA-256 digest.'
            }

            [System.IO.File]::Move($temporaryFont, $fontPath)
        } finally {
            if (Test-Path -LiteralPath $temporaryFont -PathType Leaf) {
                Remove-Item -LiteralPath $temporaryFont -Confirm:$false -ErrorAction Stop
            }
        }
    }

    if ((Get-FileHash -LiteralPath $fontPath -Algorithm SHA256 -ErrorAction Stop).Hash -ne $expectedHash) {
        throw "A different file already exists at $fontPath."
    }

    $registryParameters = @{
        Path = 'Registry::HKEY_CURRENT_USER\Software\Microsoft\Windows NT\CurrentVersion\Fonts'
        Name = 'Noto Sans JP (TrueType)'
        Value = $fontPath
        Type = 'String'
        Confirm = $false
        ErrorAction = 'Stop'
    }
    Set-WURegistryProperty @registryParameters
}
