function Invoke-WUGitPullBase {
    <#
    .SYNOPSIS
    Fast-forwards the base branch and rebases the original branch on it.

    .DESCRIPTION
    Fast-forwards the base branch and rebases the original branch on it.

    .PARAMETER Branch
    Specifies the Git branch name.

    .PARAMETER Remote
    Specifies the Git remote name.

    .PARAMETER Path
    Specifies the working directory.

    .EXAMPLE
    Invoke-WUGitPullBase

    Fast-forwards the base branch and rebases the original branch on it.
    #>
    [CmdletBinding(SupportsShouldProcess = $true)]
    param(
        [ValidatePattern('^[^-]')]
        [string]$Branch = 'main',

        [ValidatePattern('^[^-]')]
        [string]$Remote = 'origin',

        [ValidateNotNullOrEmpty()]
        [string]$Path = '.'
    )

    if (-not $PSCmdlet.ShouldProcess($Path, 'Fast-forwards the base branch and rebases the original branch on it')) {
        return
    }

    $currentBranch = Invoke-WUGitBranchCurrent -Path $Path
    $status = Invoke-WUGitCommand -Path $Path -ArgumentList @('status', '--porcelain') -CaptureOutput
    if ($status) {
        throw 'The working tree must be clean before updating the base branch.'
    }
    if ($currentBranch -eq $Branch) {
        Invoke-WUGitCommand -Path $Path -ArgumentList @('pull', '--ff-only', $Remote, $Branch)
        return
    }

    Invoke-WUGitCommand -Path $Path -ArgumentList @('switch', '--no-guess', '--', $Branch)
    try {
        Invoke-WUGitCommand -Path $Path -ArgumentList @('pull', '--ff-only', $Remote, $Branch)
    } finally {
        Invoke-WUGitCommand -Path $Path -ArgumentList @('switch', '--no-guess', '--', $currentBranch)
    }
    Invoke-WUGitCommand -Path $Path -ArgumentList @('rebase', "refs/heads/$Branch")
}
