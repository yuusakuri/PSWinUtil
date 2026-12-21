function Invoke-WUGitStashList {
    <#
    .SYNOPSIS
    Lists Git stash entries.
    #>
    [CmdletBinding()]
    [OutputType([string])]
    param(
        [ValidateNotNullOrEmpty()]
        [string]$Path = '.'
    )

    (Invoke-WUGitCommand -Path $Path -ArgumentList @('stash', 'list') -CaptureOutput) | Split-WUNewLine | Where-Object { $_ }
}
