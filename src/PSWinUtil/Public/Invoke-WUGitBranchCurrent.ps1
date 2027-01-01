function Invoke-WUGitBranchCurrent {
    [CmdletBinding()]
    [OutputType([string])]
    param(
        [ValidateNotNullOrEmpty()]
        [string]$Path = '.'
    )

    $reference = Invoke-WUGitCommand -Path $Path -ArgumentList @('symbolic-ref', 'HEAD') -CaptureOutput
    $reference.TrimEnd() -creplace '^refs/heads/', ''
}
