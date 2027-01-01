function Install-WUWingetPackage {
    [CmdletBinding(SupportsShouldProcess = $true)]
    param(
        [Parameter(Mandatory = $true, Position = 0)]
        [ValidateNotNullOrEmpty()]
        [string]$Id,

        [ValidateNotNullOrEmpty()]
        [string]$Version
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

    Invoke-WUNativeCommand -Command 'winget.exe' -ArgumentList $arguments -ErrorAction Stop | Out-Null
}
