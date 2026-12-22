function Install-WUChatGpt {
    <#
    .SYNOPSIS
    Installs ChatGPT with Windows Package Manager.

    .DESCRIPTION
    Installs the 9NT1R1C2HH7J package with an exact WinGet package ID match. Uses the Microsoft Store source.

    .EXAMPLE
    Install-WUChatGpt

    Installs ChatGPT with Windows Package Manager.

    .INPUTS
    None

    .OUTPUTS
    None
    #>
    [CmdletBinding(SupportsShouldProcess = $true)]
    param()

    if (-not $PSCmdlet.ShouldProcess('9NT1R1C2HH7J', 'Install ChatGPT with Windows Package Manager')) {
        return
    }

    $arguments = @('install', '--id', '9NT1R1C2HH7J', '--exact', '--source', 'msstore', '--accept-package-agreements', '--accept-source-agreements')
    Invoke-WUNativeCommand -Command 'winget.exe' -ArgumentList $arguments -Confirm:$false -ErrorAction Stop | Out-Null
}
