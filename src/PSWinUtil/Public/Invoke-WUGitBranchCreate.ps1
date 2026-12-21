function Invoke-WUGitBranchCreate {
    <#
    .SYNOPSIS
    Creates a local Git branch at a specified revision.
    #>
    [CmdletBinding(SupportsShouldProcess = $true)]
    param(
        [Parameter(Mandatory = $true)]
        [ValidatePattern('^[^-]')]
        [string]$Branch,

        [ValidatePattern('^[^-]')]
        [string]$Revision = 'HEAD',

        [ValidateNotNullOrEmpty()]
        [string]$Path = '.'
    )

    if (-not $PSCmdlet.ShouldProcess($Path, 'Creates a local Git branch at a specified revision')) {
        return
    }

    Invoke-WUGitCommand -Path $Path -ArgumentList @('branch', '--', $Branch, $Revision)
}
