function Invoke-WUGitBranchList {
    <#
    .SYNOPSIS
    Lists local and remote-tracking Git branches.

    .DESCRIPTION
    Lists local and remote-tracking Git branches.

    .PARAMETER Path
    Specifies the working directory.

    .EXAMPLE
    Invoke-WUGitBranchList

    Lists local and remote-tracking Git branches.
    #>
    [CmdletBinding()]
    [OutputType([string])]
    param(
        [ValidateNotNullOrEmpty()]
        [string]$Path = '.'
    )

    (Invoke-WUGitCommand -Path $Path -ArgumentList @('for-each-ref', '--format=%(refname:short)', 'refs/heads/', 'refs/remotes/') -CaptureOutput) | Split-WUNewLine | Where-Object { $_ }
}
