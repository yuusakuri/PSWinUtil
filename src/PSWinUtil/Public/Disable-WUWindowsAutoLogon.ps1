function Disable-WUWindowsAutoLogon {
    [Diagnostics.CodeAnalysis.SuppressMessageAttribute(
        'PSShouldProcess',
        '',
        Justification = 'Registry commands and Set-WUAutoLogonPassword evaluate each delegated change.'
    )]
    [CmdletBinding(SupportsShouldProcess = $true)]
    [OutputType('PSWinUtil.WindowsAutoLogon')]
    param(
        [Parameter()]
        [switch]$PassThru
    )

    $registryPath = 'Registry::HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Winlogon'
    $shouldProcessParameters = Select-WUBoundParameter -BoundParameters $PSBoundParameters -Name 'WhatIf', 'Confirm'

    $disabledParameters = @{
        Path = $registryPath
        Name = 'AutoAdminLogon'
        Value = '0'
        Type = 'String'
    }
    Set-WURegistryProperty @disabledParameters @shouldProcessParameters
    Set-WUAutoLogonPassword -Password $null @shouldProcessParameters
    Remove-WURegistryProperty -Path $registryPath -Name 'DefaultPassword' @shouldProcessParameters
    Remove-WURegistryProperty -Path $registryPath -Name 'DefaultUserName' @shouldProcessParameters
    Remove-WURegistryProperty -Path $registryPath -Name 'DefaultDomainName' @shouldProcessParameters

    if ($PassThru) {
        Get-WUWindowsAutoLogon
    }
}
