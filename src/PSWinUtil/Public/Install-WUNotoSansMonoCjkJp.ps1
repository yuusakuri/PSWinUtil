function Install-WUNotoSansMonoCjkJp {
    <#
    .SYNOPSIS
    Installs Noto Sans Mono CJK JP for the current Windows user.

    .EXAMPLE
    Install-WUNotoSansMonoCjkJp

    .DESCRIPTION
    Installs Noto Sans Mono CJK JP for the current Windows user.
    #>
    [CmdletBinding(SupportsShouldProcess = $true)]
    param()

    if (-not $PSCmdlet.ShouldProcess('NotoSansMonoCjkJp', 'Installs Noto Sans Mono CJK JP for the current Windows user')) {
        return
    }

    Install-WUUserFontPackage -Uri 'https://github.com/notofonts/noto-cjk/releases/download/Sans2.004/11_NotoSansMonoCJKjp.zip' -Sha256 '6c8faf475ce78fa37486dd5d8920e4bb4450b1b0f3c497edf3ba2d25cf52ab78' -FontFile @('NotoSansMonoCJKjp-Regular.otf', 'NotoSansMonoCJKjp-Bold.otf') -Archive
}
