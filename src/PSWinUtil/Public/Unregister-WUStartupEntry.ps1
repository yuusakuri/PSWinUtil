function Unregister-WUStartupEntry {
    [Diagnostics.CodeAnalysis.SuppressMessageAttribute(
        'PSShouldProcess',
        '',
        Justification = 'Remove-WURegistryProperty evaluates ShouldProcess for the delegated change.'
    )]
    [CmdletBinding(SupportsShouldProcess = $true)]
    param(
        [Parameter(Mandatory = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$Name,

        [Parameter()]
        [ValidateSet('User', 'Machine')]
        [string[]]$Scope = 'User'
    )

    $shouldProcessParameters = Select-WUBoundParameter -BoundParameters $PSBoundParameters -Name 'WhatIf', 'Confirm'

    foreach ($targetScope in @($Scope | Select-Object -Unique)) {
        $registryPath = switch ($targetScope) {
            'User' { 'Registry::HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Run' }
            'Machine' { 'Registry::HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Run' }
        }
        $removeParameters = @{
            Path = $registryPath
            Name = $Name
        }
        Remove-WURegistryProperty @removeParameters @shouldProcessParameters
    }
}
