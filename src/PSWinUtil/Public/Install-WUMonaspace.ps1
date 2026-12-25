function Install-WUMonaspace {
    <#
    .SYNOPSIS
    Installs the Monaspace variable fonts for the current user.

    .DESCRIPTION
    Downloads the Monaspace 1.400 variable fonts from the GitHub Next release, checks the SHA-256 digest of the package, and installs the five families for the current Windows user: Neon, Argon, Xenon, Radon, and Krypton. Each variable font contains every weight and width. The fonts are loaded into the current session, so most apps can use them without signing out. The font directory requires no elevation.

    .EXAMPLE
    Install-WUMonaspace

    Installs the Monaspace fonts for the current user.

    .INPUTS
    None

    .OUTPUTS
    None
    #>
    [CmdletBinding(SupportsShouldProcess = $true)]
    param()

    if (-not $PSCmdlet.ShouldProcess('Monaspace', 'Install the fonts for the current user')) {
        return
    }

    $fontParameters = @{
        Uri = 'https://github.com/githubnext/monaspace/releases/download/v1.400/monaspace-variable-v1.400.zip'
        Sha256 = 'b69a7f2a3c455c89dcb6cc23b61bb3fb8beecba728ccdebeccd80577e58de0c8'
        FontFile = @(
            'Monaspace Neon Var.ttf'
            'Monaspace Argon Var.ttf'
            'Monaspace Xenon Var.ttf'
            'Monaspace Radon Var.ttf'
            'Monaspace Krypton Var.ttf'
        )
        Archive = $true
    }
    Install-WUUserFontPackage @fontParameters
}
