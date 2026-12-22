function Invoke-WUGitSubmoduleUpdate {
    <#
    .SYNOPSIS
    Initializes and updates selected Git submodules.

    .DESCRIPTION
    Initializes and updates selected Git submodules.

    .PARAMETER SubmodulePath
    Specifies the submodule paths relative to the repository.

    .PARAMETER All
    Selects every applicable item.

    .PARAMETER Recurse
    Also processes nested items.

    .PARAMETER Path
    Specifies the working directory.

    .EXAMPLE
    Invoke-WUGitSubmoduleUpdate -SubmodulePath modules/example

    Initializes and updates selected Git submodules.
    #>
    [CmdletBinding(SupportsShouldProcess = $true)]
    param(
        [Parameter(Mandatory = $true, ParameterSetName = 'Selected')]
        [string[]]$SubmodulePath,

        [Parameter(Mandatory = $true, ParameterSetName = 'All')]
        [switch]$All,

        [switch]$Recurse,

        [ValidateNotNullOrEmpty()]
        [string]$Path = '.'
    )

    if (-not $PSCmdlet.ShouldProcess($Path, 'Initializes and updates selected Git submodules')) {
        return
    }

    $arguments = @('submodule', 'update', '--init')
    if ($Recurse) {
        $arguments += '--recursive'
    }
    if (-not $All) {
        $arguments += @('--') + $SubmodulePath
    }
    Invoke-WUGitCommand -Path $Path -ArgumentList $arguments
}
