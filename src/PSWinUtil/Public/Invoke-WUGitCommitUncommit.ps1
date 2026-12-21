function Invoke-WUGitCommitUncommit {
    <#
    .SYNOPSIS
    Moves HEAD back one commit and keeps the changes staged.
    #>
    [CmdletBinding(SupportsShouldProcess = $true)]
    param(
        [ValidateNotNullOrEmpty()]
        [string]$Path = '.'
    )

    if (-not $PSCmdlet.ShouldProcess($Path, 'Moves HEAD back one commit and keeps the changes staged')) {
        return
    }

    Invoke-WUGitCommand -Path $Path -ArgumentList @('reset', '--soft', 'HEAD^', '--')
}
