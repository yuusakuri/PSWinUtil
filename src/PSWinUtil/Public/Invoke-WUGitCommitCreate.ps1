function Invoke-WUGitCommitCreate {
    <#
    .SYNOPSIS
    Creates a Git commit with the specified message.

    .DESCRIPTION
    Creates a Git commit with the specified message.

    .PARAMETER Message
    Specifies the message text.

    .PARAMETER Path
    Specifies the working directory.

    .EXAMPLE
    Invoke-WUGitCommitCreate -Message 'Update documentation'

    Creates a Git commit with the specified message.
    #>
    [CmdletBinding(SupportsShouldProcess = $true)]
    param(
        [Parameter(Mandatory = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$Message,

        [ValidateNotNullOrEmpty()]
        [string]$Path = '.'
    )

    if (-not $PSCmdlet.ShouldProcess($Path, 'Creates a Git commit with the specified message')) {
        return
    }

    Invoke-WUGitCommand -Path $Path -ArgumentList @('commit', '-m', $Message)
}
