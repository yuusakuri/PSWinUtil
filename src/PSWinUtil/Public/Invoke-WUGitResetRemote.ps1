function Invoke-WUGitResetRemote {
    <#
    .SYNOPSIS
    Resets the current Git branch to the same branch on a remote.

    .DESCRIPTION
    Resets the current Git branch to the same branch on a remote.

    .PARAMETER Remote
    Specifies the Git remote name.

    .PARAMETER Path
    Specifies the working directory.

    .EXAMPLE
    Invoke-WUGitResetRemote

    Resets the current Git branch to the same branch on a remote.
    #>
    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    param(
        [ValidatePattern('^[^-]')]
        [string]$Remote = 'origin',

        [ValidateNotNullOrEmpty()]
        [string]$Path = '.'
    )

    if (-not $PSCmdlet.ShouldProcess($Path, 'Resets the current Git branch to the same branch on a remote')) {
        return
    }

    $currentBranch = Invoke-WUGitBranchCurrent -Path $Path
    Invoke-WUGitCommand -Path $Path -ArgumentList @('fetch', $Remote)
    Invoke-WUGitCommand -Path $Path -ArgumentList @('reset', '--hard', "refs/remotes/$Remote/$currentBranch", '--')
}
