function Install-WUMonaspace {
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
