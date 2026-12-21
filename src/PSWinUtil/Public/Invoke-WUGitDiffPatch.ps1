function Invoke-WUGitDiffPatch {
    <#
    .SYNOPSIS
    Shows the Git patch for a revision range or the latest commit.

    .DESCRIPTION
    Shows the Git patch for a revision range or the latest commit.

    .PARAMETER BaseRevision
    Specifies the base revision for the comparison.

    .PARAMETER TargetRevision
    Specifies the target revision for the comparison.

    .PARAMETER Latest
    Selects the latest available stable version or the current commit, depending on the command.

    .PARAMETER Path
    Specifies the working directory.

    .EXAMPLE
    Invoke-WUGitDiffPatch -BaseRevision HEAD~1

    Shows the Git patch for a revision range or the latest commit.
    #>
    [CmdletBinding()]
    [OutputType([string])]
    param(
        [Parameter(Mandatory = $true, ParameterSetName = 'Range')]
        [ValidatePattern('^[^-]')]
        [string]$BaseRevision,

        [Parameter(ParameterSetName = 'Range')]
        [ValidatePattern('^[^-]')]
        [string]$TargetRevision = 'HEAD',

        [Parameter(Mandatory = $true, ParameterSetName = 'Latest')]
        [switch]$Latest,

        [ValidateNotNullOrEmpty()]
        [string]$Path = '.'
    )

    if ($Latest) {
        $revisions = @('HEAD')
        $operation = @('show', '--format=')
    } else {
        $revisions = @($BaseRevision, $TargetRevision)
        $operation = @('diff')
    }

    (Invoke-WUGitCommand -Path $Path -ArgumentList ($operation + $revisions + '--') -CaptureOutput)
}
