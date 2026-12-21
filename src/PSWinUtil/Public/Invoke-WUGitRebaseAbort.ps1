function Invoke-WUGitRebaseAbort {
    <#
    .SYNOPSIS
    Aborts an in-progress rebase.

    .DESCRIPTION
    Aborts an in-progress rebase.

    .PARAMETER Path
    Specifies the working directory.

    .EXAMPLE
    Invoke-WUGitRebaseAbort

    Aborts an in-progress rebase.
    #>
    [CmdletBinding(SupportsShouldProcess = $true)]
    param(
        [ValidateNotNullOrEmpty()]
        [string]$Path = '.'
    )

    if (-not $PSCmdlet.ShouldProcess($Path, 'Aborts an in-progress rebase')) {
        return
    }

    Invoke-WUGitCommand -Path $Path -ArgumentList @('rebase', '--abort')
}
