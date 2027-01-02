function Install-WUChatGpt {
    [CmdletBinding(SupportsShouldProcess = $true)]
    param()

    if (-not $PSCmdlet.ShouldProcess('9NT1R1C2HH7J', 'Install ChatGPT with Windows Package Manager')) {
        return
    }

    Install-WUWingetPackage -Id '9NT1R1C2HH7J' -Source 'msstore' -WhatIf:$false -Confirm:$false -ErrorAction Stop
}
