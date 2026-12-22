function Invoke-WUGitConfigSetHttpBuffer {
    <#
    .SYNOPSIS
    Sets the buffer size in bytes for Git HTTP requests.

    .DESCRIPTION
    Sets the buffer size in bytes for Git HTTP requests.

    .PARAMETER Bytes
    Specifies the buffer size in bytes.

    .PARAMETER Local
    Writes to the repository configuration.

    .PARAMETER Path
    Specifies the working directory.

    .EXAMPLE
    Invoke-WUGitConfigSetHttpBuffer -Bytes 524288

    Sets the buffer size in bytes for Git HTTP requests.
    #>
    [CmdletBinding(SupportsShouldProcess = $true)]
    param(
        [ValidateRange(1, 2147483647)]
        [Parameter(Mandatory = $true)]
        [int]$Bytes,

        [switch]$Local,

        [ValidateNotNullOrEmpty()]
        [string]$Path = '.'
    )

    if (-not $PSCmdlet.ShouldProcess($Path, 'Sets the buffer size in bytes for Git HTTP requests')) {
        return
    }

    $scope = if ($Local) { '--local' } else { '--global' }
    Invoke-WUGitCommand -Path $Path -ArgumentList @('config', $scope, '--replace-all', 'http.postBuffer', [string]$Bytes)
}
