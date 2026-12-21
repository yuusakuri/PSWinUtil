function Invoke-WUGitRebaseContinue {
    <#
    .SYNOPSIS
    Continues an in-progress rebase.

    .DESCRIPTION
    Continues an in-progress rebase.

    .PARAMETER Path
    Specifies the working directory.

    .EXAMPLE
    Invoke-WUGitRebaseContinue

    Continues an in-progress rebase.
    #>
    [CmdletBinding(SupportsShouldProcess = $true)]
    param(
        [ValidateNotNullOrEmpty()]
        [string]$Path = '.'
    )

    if (-not $PSCmdlet.ShouldProcess($Path, 'Continues an in-progress rebase')) {
        return
    }

    Invoke-WUGitCommand -Path $Path -ArgumentList @('rebase', '--continue')
}
