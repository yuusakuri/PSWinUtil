function Invoke-WUGitFetchUnshallow {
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
