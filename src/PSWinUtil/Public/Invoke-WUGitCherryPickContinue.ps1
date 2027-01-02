function Invoke-WUGitCherryPickContinue {
    [CmdletBinding(SupportsShouldProcess = $true)]
    param(
        [ValidateNotNullOrEmpty()]
        [string]$Path = '.'
    )

    if (-not $PSCmdlet.ShouldProcess($Path, 'Continues an in-progress cherry-pick')) {
        return
    }

    Invoke-WUGitCommand -Path $Path -ArgumentList @('cherry-pick', '--continue')
}
