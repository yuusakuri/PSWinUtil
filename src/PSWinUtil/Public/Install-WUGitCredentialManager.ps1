function Install-WUGitCredentialManager {
    <#
    .SYNOPSIS
    Installs Git Credential Manager for the current user.

    .DESCRIPTION
    Installs Git Credential Manager for the current user.

    .EXAMPLE
    Install-WUGitCredentialManager

    Installs Git Credential Manager for the current user.
    #>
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
    $architecture = if ($env:PROCESSOR_ARCHITEW6432) { $env:PROCESSOR_ARCHITEW6432 } else { $env:PROCESSOR_ARCHITECTURE }
    $variant = switch ($architecture) {
        'AMD64' { 'x64' }
        'ARM64' { 'arm64' }
        default { throw "No Git Credential Manager package is available for $architecture." }
    }
    $temporaryPath = Join-Path -Path ([IO.Path]::GetTempPath()) -ChildPath ("gcm-" + [guid]::NewGuid().ToString('N') + '.exe')
    try {
        Save-WUGitHubReleaseAsset -Repository 'git-ecosystem/git-credential-manager' -NamePattern "^gcmuser-win-$variant-\d[^/]*\.exe$" -LiteralPath $temporaryPath
        [void](Invoke-WUNativeCommand -Command $temporaryPath -ArgumentList @('/VERYSILENT', '/NORESTART') -WhatIf:$false -Confirm:$false -ErrorAction Stop)
        Update-WUProcessEnvironment
    } finally {
        if (Test-Path -LiteralPath $temporaryPath) {
            Remove-Item -LiteralPath $temporaryPath -Confirm:$false -ErrorAction Stop
        }
    }
}
