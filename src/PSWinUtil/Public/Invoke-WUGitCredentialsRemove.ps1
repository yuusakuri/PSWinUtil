function Invoke-WUGitCredentialsRemove {
    <#
    .SYNOPSIS
    Removes a saved HTTPS Git credential from the configured credential helper.

    .DESCRIPTION
    Removes a saved HTTPS Git credential from the configured credential helper.

    .PARAMETER RepositoryUri
    Specifies the HTTPS repository URL. The credential helper uses its configured host and path matching rules.

    .PARAMETER Path
    Specifies the working directory.

    .PARAMETER RemoveHelperSetting
    Also clears the credential helper setting from the local repository.

    .EXAMPLE
    Invoke-WUGitCredentialsRemove -RepositoryUri 'https://example.com/team/project.git' -WhatIf

    Removes a saved HTTPS Git credential from the configured credential helper.
    #>
    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    param(
        [Parameter(Mandatory = $true)]
        [ValidateNotNull()]
        [uri]$RepositoryUri,

        [ValidateNotNullOrEmpty()]
        [string]$Path = '.',

        [switch]$RemoveHelperSetting
    )

    if (-not $PSCmdlet.ShouldProcess($RepositoryUri.Host, 'Removes a saved HTTPS Git credential from the configured credential helper')) {
        return
    }

    if (-not $RepositoryUri.IsAbsoluteUri -or $RepositoryUri.Scheme -ne 'https' -or
        $RepositoryUri.UserInfo -or $RepositoryUri.Query -or $RepositoryUri.Fragment) {
        throw 'Specify an HTTPS repository URI without user information, query, or fragment.'
    }
    $directory = ConvertTo-WUFullPath -Path $Path
    $application = Get-Command -Name 'git' -CommandType Application -ErrorAction Stop | Select-Object -First 1
    $arguments = @('-C', $directory, 'credential', 'reject')
    $process = [Diagnostics.Process]::new()
    try {
        $process.StartInfo.FileName = $application.Path
        $process.StartInfo.Arguments = ($arguments | ForEach-Object { ConvertTo-WUCommandLineArgument -Argument $_ }) -join ' '
        $process.StartInfo.UseShellExecute = $false
        $process.StartInfo.RedirectStandardInput = $true
        $process.StartInfo.EnvironmentVariables['GIT_TERMINAL_PROMPT'] = '0'
        Start-WURedirectedInputProcess -Process $process
        try {
            $process.StandardInput.WriteLine("url=$($RepositoryUri.AbsoluteUri)")
            $process.StandardInput.WriteLine()
        } finally {
            $process.StandardInput.Close()
        }

        $process.WaitForExit()
        if ($process.ExitCode -ne 0) {
            throw "Git credential reject exited with code $($process.ExitCode)."
        }
        if ($RemoveHelperSetting) {
            [void](Invoke-WUNativeCommand -Command 'git' -ArgumentList @('-C', $directory, 'config', '--local', '--unset-all', 'credential.helper') -ContinueExitCodes 5 -WhatIf:$false -Confirm:$false -ErrorAction Stop)
        }
    } finally {
        $process.Dispose()
    }
}
