function Invoke-WUGitCommitRevert {
    <#
    .SYNOPSIS
    Reverts a Git commit.
    #>
    [CmdletBinding(SupportsShouldProcess = $true)]
    param(
        [Parameter(Mandatory = $true)]
        [ValidatePattern('^[^-]')]
        [string]$Revision,

        [ValidateNotNullOrEmpty()]
        [string]$Path = '.'
    )

    if (-not $PSCmdlet.ShouldProcess($Path, 'Reverts a Git commit')) {
        return
    }

    Invoke-WUGitCommand -Path $Path -ArgumentList @('revert', '--no-edit', $Revision)
}
