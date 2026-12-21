function Invoke-WUGitDiffPatch {
    <#
    .SYNOPSIS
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
