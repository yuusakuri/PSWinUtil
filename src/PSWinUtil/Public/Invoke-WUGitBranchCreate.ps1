function Invoke-WUGitBranchCreate {
    <#
    .SYNOPSIS
    Creates a local Git branch at a specified revision.

    .DESCRIPTION
    Creates a local Git branch at a specified revision.

    .PARAMETER Branch
    Specifies the Git branch name.

    .PARAMETER Revision
    Specifies the Git revision.

    .PARAMETER Path
    Specifies the working directory.

    .EXAMPLE
    Invoke-WUGitBranchCreate -Branch main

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
