function Invoke-WUGitCherryPickAbort {
    <#
    .SYNOPSIS
    Aborts an in-progress cherry-pick.

    .DESCRIPTION
    Aborts an in-progress cherry-pick.

    .PARAMETER Path
    Specifies the working directory.

    .EXAMPLE
    Invoke-WUGitCherryPickAbort

    Aborts an in-progress cherry-pick.
    #>
    [CmdletBinding(SupportsShouldProcess = $true)]
    param(
        [ValidateNotNullOrEmpty()]
        [string]$Path = '.'
    )

    if (-not $PSCmdlet.ShouldProcess($Path, 'Aborts an in-progress cherry-pick')) {
        return
    }

    Invoke-WUGitCommand -Path $Path -ArgumentList @('cherry-pick', '--abort')
}
