function Install-WUUdevGothic {
    <#
    .SYNOPSIS
    Installs UDEV Gothic for the current Windows user.

    .EXAMPLE
    Install-WUUdevGothic

    .DESCRIPTION
    Installs UDEV Gothic for the current Windows user.
    #>
    [CmdletBinding(SupportsShouldProcess = $true)]
    param()

    if (-not $PSCmdlet.ShouldProcess('UdevGothic', 'Installs UDEV Gothic for the current Windows user')) {
        return
    }

    Install-WUUserFontPackage -Uri 'https://github.com/yuru7/udev-gothic/releases/download/v2.2.0/UDEVGothic_v2.2.0.zip' -Sha256 'c104c171f6ed8922ca52d74cd915a271e427f1e884e51431aae71d99e8b3b47b' -FontFile @('UDEVGothic-Regular.ttf', 'UDEVGothic-Bold.ttf', 'UDEVGothic-Italic.ttf', 'UDEVGothic-BoldItalic.ttf') -Archive
}
