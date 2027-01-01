function Invoke-WUGitStashList {
    [CmdletBinding()]
    [OutputType([string])]
    param(
        [ValidateNotNullOrEmpty()]
        [string]$Path = '.'
    )

    (Invoke-WUGitCommand -Path $Path -ArgumentList @('stash', 'list') -CaptureOutput) | Split-WUNewLine | Where-Object { $_ }
}
