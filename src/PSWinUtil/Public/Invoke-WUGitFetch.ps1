function Invoke-WUGitFetch {
    <#
    .SYNOPSIS
    Fetches remote Git refs.

    .DESCRIPTION
    Fetches remote Git refs.

    .PARAMETER Remote
    Specifies the Git remote name.

    .PARAMETER All
    Selects every applicable item.

    .PARAMETER Path
    Specifies the working directory.

    .EXAMPLE
    Invoke-WUGitFetch

    Fetches remote Git refs.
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

    if (-not $PSCmdlet.ShouldProcess($Path, 'Fetches remote Git refs')) {
        return
    }

    $remoteArgument = if ($All) { '--all' } else { $Remote }
    Invoke-WUGitCommand -Path $Path -ArgumentList @('fetch', $remoteArgument)
}
