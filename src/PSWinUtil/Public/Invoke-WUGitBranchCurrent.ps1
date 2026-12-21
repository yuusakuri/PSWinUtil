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

    (Invoke-WUGitCommand -Path $Path -ArgumentList @('symbolic-ref', '--short', 'HEAD') -CaptureOutput) | Split-WUNewLine | Where-Object { $_ }
}
