function Invoke-WUGitStashPush {
    <#
    .SYNOPSIS
    Saves tracked and untracked changes in a Git stash.
    #>
    [CmdletBinding(SupportsShouldProcess = $true)]
    param(
        [ValidateNotNullOrEmpty()]
        [string]$Message,

        [ValidateNotNullOrEmpty()]
        [string]$Path = '.'
    )

    if (-not $PSCmdlet.ShouldProcess($Path, 'Saves tracked and untracked changes in a Git stash')) {
        return
    }

    $arguments = @('stash', 'push', '--include-untracked')
    if ($PSBoundParameters.ContainsKey('Message')) {
        $arguments += @('-m', $Message)
    }
    Invoke-WUGitCommand -Path $Path -ArgumentList $arguments
}
