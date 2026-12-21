function Invoke-WUGitCherryPick {
    <#
    .SYNOPSIS
    Fetches and applies a specified Git commit.
    #>
    [CmdletBinding(SupportsShouldProcess = $true)]
    param(
        [Parameter(Mandatory = $true)]
        [ValidatePattern('^[^-]')]
        [string]$Revision,

        [ValidatePattern('^[^-]')]
        [string]$Remote = 'origin',

        [ValidateNotNullOrEmpty()]
        [string]$Path = '.'
    )

    if (-not $PSCmdlet.ShouldProcess($Path, 'Fetches and applies a specified Git commit')) {
        return
    }

    $exists = Invoke-WUGitCommand -Path $Path -ArgumentList @('rev-parse', '--verify', '--quiet', '--end-of-options', "$Revision^{commit}") -CaptureOutput -ContinueExitCodes 1
    if (-not $exists) {
        Invoke-WUGitCommand -Path $Path -ArgumentList @('fetch', $Remote, $Revision)
        $Revision = 'FETCH_HEAD'
    }
    Invoke-WUGitCommand -Path $Path -ArgumentList @('cherry-pick', $Revision)
}
