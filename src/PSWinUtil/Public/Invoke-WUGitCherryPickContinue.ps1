function Invoke-WUGitCherryPickContinue {
    <#
    .SYNOPSIS
    Continues an in-progress cherry-pick.

    .DESCRIPTION
    Continues an in-progress cherry-pick.

    .PARAMETER Path
    Specifies the working directory.

    .EXAMPLE
    Invoke-WUGitCherryPickContinue

    Continues an in-progress cherry-pick.
    #>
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
