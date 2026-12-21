function Invoke-WUGitStashPush {
    <#
    .SYNOPSIS
    Saves tracked and untracked changes in a Git stash.

    .DESCRIPTION
    Saves tracked and untracked changes in a Git stash.

    .PARAMETER Message
    Specifies the message text.

    .PARAMETER Path
    Specifies the working directory.

    .EXAMPLE
    Invoke-WUGitStashPush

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
