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
    $arguments = @('install', '--id', 'Git.GCM', '--exact', '--source', 'winget', '--scope', 'user', '--accept-source-agreements', '--accept-package-agreements')
    [void](Invoke-WUNativeCommand -Command 'winget.exe' -ArgumentList $arguments -WhatIf:$false -Confirm:$false -ErrorAction Stop)
    Update-WUProcessEnvironment
}
