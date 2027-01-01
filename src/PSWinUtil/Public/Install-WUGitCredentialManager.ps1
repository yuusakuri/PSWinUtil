function Install-WUGitCredentialManager {
    [CmdletBinding(SupportsShouldProcess = $true)]
    param()

    if (-not $PSCmdlet.ShouldProcess('GitCredentialManager', 'Installs Git Credential Manager for the current user')) {
        return
    }

    if (-not (Test-WUCommand -Name 'git.exe')) {
        Install-WUGit -Confirm:$false -ErrorAction Stop
    }
    $installed = Invoke-WUNativeCommand -Command 'git.exe' -ArgumentList @('credential-manager', '--version') -CaptureOutput -ContinueExitCodes 1, 128 -WhatIf:$false -Confirm:$false -ErrorAction Stop
    if ($installed.ExitCode -eq 0) {
        return
    }
    Install-WUWingetPackage -Id 'Git.GCM' -Source 'winget' -Scope 'user' -WhatIf:$false -Confirm:$false -ErrorAction Stop
    Update-WUProcessEnvironment
}
