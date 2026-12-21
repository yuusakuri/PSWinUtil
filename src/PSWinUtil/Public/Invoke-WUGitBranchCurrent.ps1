function Invoke-WUGitBranchCurrent {
    <#
    .SYNOPSIS
    Gets the current Git branch name.

    .DESCRIPTION
    Gets the current Git branch name.

    .PARAMETER Path
    Specifies the working directory.

    .EXAMPLE
    Invoke-WUGitBranchCurrent

    Gets the current Git branch name.
    #>
    [CmdletBinding()]
    [OutputType([string])]
    param(
        [ValidateNotNullOrEmpty()]
        [string]$Path = '.'
    )

    $reference = Invoke-WUGitCommand -Path $Path -ArgumentList @('symbolic-ref', 'HEAD') -CaptureOutput
    $reference.TrimEnd() -creplace '^refs/heads/', ''
}
