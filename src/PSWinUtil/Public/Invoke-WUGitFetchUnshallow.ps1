function Invoke-WUGitFetchUnshallow {
    <#
    .SYNOPSIS
    Fetches the remaining history of a shallow Git repository.

    .DESCRIPTION
    Fetches the remaining history of a shallow Git repository.

    .PARAMETER Remote
    Specifies the Git remote name.

    .PARAMETER All
    Selects every applicable item.

    .PARAMETER Path
    Specifies the working directory.

    .EXAMPLE
    Invoke-WUGitFetchUnshallow

    Fetches the remaining history of a shallow Git repository.
    #>
    [CmdletBinding(SupportsShouldProcess = $true)]
    param(
        [Parameter(ParameterSetName = 'Remote')]
        [ValidatePattern('^[^-]')]
        [string]$Remote = 'origin',

        [Parameter(Mandatory = $true, ParameterSetName = 'All')]
        [switch]$All,

        [ValidateNotNullOrEmpty()]
        [string]$Path = '.'
    )

    if (-not $PSCmdlet.ShouldProcess($Path, 'Fetches the remaining history of a shallow Git repository')) {
        return
    }

    $remoteArgument = if ($All) { '--all' } else { $Remote }
    Invoke-WUGitCommand -Path $Path -ArgumentList @('fetch', '--unshallow', $remoteArgument)
}
