function Install-WUGit {
    [Diagnostics.CodeAnalysis.SuppressMessageAttribute(
        'PSShouldProcess',
        '',
        Justification = 'Install-WUWingetPackage evaluates ShouldProcess for the delegated installation.'
    )]
    [CmdletBinding(SupportsShouldProcess = $true)]
    param()

    $shouldProcessParameters = Select-WUBoundParameter -BoundParameters $PSBoundParameters -Name 'WhatIf', 'Confirm'

    if (Test-WUCommand -Name 'git.exe') {
        return
    }

    Install-WUWingetPackage -Id 'Git.Git' @shouldProcessParameters
    if ($WhatIfPreference) {
        return
    }

    Update-WUProcessEnvironment
    Assert-WUCommand -Name 'git.exe'
}
