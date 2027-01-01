function Install-WUWingetPackage {
    [CmdletBinding(SupportsShouldProcess = $true)]
    param(
        [Parameter(Mandatory = $true, Position = 0)]
        [ValidateNotNullOrEmpty()]
        [string]$Id,

        [ValidateNotNullOrEmpty()]
        [string]$Version,

        [ValidateSet('winget', 'msstore')]
        [string]$Source,

        [ValidateSet('user', 'machine')]
        [string]$Scope,

        [ValidateNotNullOrEmpty()]
        [string]$Override
    )

    if (-not $PSCmdlet.ShouldProcess($Id, 'Install exact package with Windows Package Manager')) {
        return
    }

    Assert-WUCommand -Name 'winget.exe'
    $arguments = @(
        'install'
        '--id'
        $Id
        '--exact'
        '--accept-source-agreements'
        '--accept-package-agreements'
    )

    if ($PSBoundParameters.ContainsKey('Version')) {
        $arguments += @('--version', $Version)
    }
    if ($PSBoundParameters.ContainsKey('Source')) {
        $arguments += @('--source', $Source)
    }
    if ($PSBoundParameters.ContainsKey('Scope')) {
        $arguments += @('--scope', $Scope)
    }
    if ($PSBoundParameters.ContainsKey('Override')) {
        $arguments += @('--override', $Override)
    }

    Invoke-WUNativeCommand -Command 'winget.exe' -ArgumentList $arguments -ErrorAction Stop | Out-Null
}
