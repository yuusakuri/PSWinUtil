function Invoke-WUGitCloneShallow {
    <#
    .SYNOPSIS
    Clones a Git repository with a limited history.

    .DESCRIPTION
    Clones a Git repository with a limited history.

    .PARAMETER Repository
    Specifies the repository URL or local repository path.

    .PARAMETER Destination
    Specifies the destination path.

    .PARAMETER Depth
    Specifies the number of commits to fetch.

    .PARAMETER Path
    Specifies the working directory.

    .EXAMPLE
    Invoke-WUGitCloneShallow -Repository https://example.com/project.git -Destination '.\project'

    Clones a Git repository with a limited history.
    #>
    [CmdletBinding(SupportsShouldProcess = $true)]
    param(
        [Parameter(Mandatory = $true)]
        [ValidatePattern('^[^-]')]
        [string]$Repository,

        [Parameter(Mandatory = $true)]
        [string]$Destination,

        [ValidateRange(1, 2147483647)]
        [int]$Depth = 1,

        [ValidateNotNullOrEmpty()]
        [string]$Path = '.'
    )

    if (-not $PSCmdlet.ShouldProcess($Path, 'Clones a Git repository with a limited history')) {
        return
    }

    Invoke-WUGitCommand -Path $Path -ArgumentList @('clone', '--depth', [string]$Depth, '--', $Repository, $Destination)
}
