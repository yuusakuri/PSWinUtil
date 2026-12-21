function Invoke-WUGitRebaseAbort {
    <#
    .SYNOPSIS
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
