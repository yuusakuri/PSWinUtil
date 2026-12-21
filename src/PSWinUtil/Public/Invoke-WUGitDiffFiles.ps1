function Invoke-WUGitDiffFiles {
    <#
    .SYNOPSIS
    Lists changed Git paths for a revision range or the latest commit.
    #>
    [Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSUseSingularNouns', '', Justification = 'Files identifies the BashStock operation for listing changed paths.')]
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
        $operation = @('show', '--format=', '--name-only', '-z')
    } else {
        $revisions = @($BaseRevision, $TargetRevision)
        $operation = @('diff', '--name-only', '-z')
    }

    (Invoke-WUGitCommand -Path $Path -ArgumentList ($operation + $revisions + '--') -CaptureOutput) -split [char]0 | Where-Object { $_ }
}
