function Install-WUChatGpt {
    [CmdletBinding(SupportsShouldProcess = $true)]
    param()

    if (-not $PSCmdlet.ShouldProcess('9NT1R1C2HH7J', 'Install ChatGPT with Windows Package Manager')) {
        return
    }

    $arguments = @('install', '--id', '9NT1R1C2HH7J', '--exact', '--source', 'msstore', '--accept-package-agreements', '--accept-source-agreements')
    Invoke-WUNativeCommand -Command 'winget.exe' -ArgumentList $arguments -Confirm:$false -ErrorAction Stop | Out-Null
}
