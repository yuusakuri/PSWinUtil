function Invoke-WUGitCommitAmend {
    <#
    .SYNOPSIS
    Amends the latest Git commit and keeps its message.

    .DESCRIPTION
    Amends the latest Git commit and keeps its message.

    .PARAMETER Path
    Specifies the working directory.

    .EXAMPLE
    Invoke-WUGitCommitAmend

    Amends the latest Git commit and keeps its message.
    #>
    [CmdletBinding(SupportsShouldProcess = $true)]
    param(
        [ValidateNotNullOrEmpty()]
        [string]$Path = '.'
    )

    if (-not $PSCmdlet.ShouldProcess($Path, 'Amends the latest Git commit and keeps its message')) {
        return
    }

    Invoke-WUGitCommand -Path $Path -ArgumentList @('commit', '--amend', '--no-edit')
}
