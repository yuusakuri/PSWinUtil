function Enable-WUWindowsAutoLogon {
    [Diagnostics.CodeAnalysis.SuppressMessageAttribute(
        'PSShouldProcess',
        '',
        Justification = 'Registry commands and Set-WUAutoLogonPassword evaluate each delegated change.'
    )]
    [CmdletBinding(SupportsShouldProcess = $true)]
    [OutputType('PSWinUtil.WindowsAutoLogon')]
    param(
        [Parameter(Mandatory = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$UserName,

        [Parameter(Mandatory = $true)]
        [ValidateNotNull()]
        [ValidateScript({ $_.Length -le 32766 })]
        [securestring]$Password,

        [Parameter()]
        [ValidateNotNullOrEmpty()]
        [string]$Domain,

        [Parameter()]
        [switch]$PassThru
    )

    $registryPath = 'Registry::HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Winlogon'
    $shouldProcessParameters = Select-WUBoundParameter -BoundParameters $PSBoundParameters -Name 'WhatIf', 'Confirm'

    $userNameParameters = @{
        Path = $registryPath
        Name = 'DefaultUserName'
        Value = $UserName
        Type = 'String'
    }
    Set-WURegistryProperty @userNameParameters @shouldProcessParameters

    if ($PSBoundParameters.ContainsKey('Domain')) {
        $domainParameters = @{
            Path = $registryPath
            Name = 'DefaultDomainName'
            Value = $Domain
            Type = 'String'
        }
        Set-WURegistryProperty @domainParameters @shouldProcessParameters
    } else {
        Remove-WURegistryProperty -Path $registryPath -Name 'DefaultDomainName' @shouldProcessParameters
    }

    Set-WUAutoLogonPassword -Password $Password @shouldProcessParameters
    # Winlogon also reads a plain-text DefaultPassword value. Remove it so that only the encrypted secret holds the password.
    Remove-WURegistryProperty -Path $registryPath -Name 'DefaultPassword' @shouldProcessParameters

    $enabledParameters = @{
        Path = $registryPath
        Name = 'AutoAdminLogon'
        Value = '1'
        Type = 'String'
    }
    Set-WURegistryProperty @enabledParameters @shouldProcessParameters

    if ($PassThru) {
        Get-WUWindowsAutoLogon
    }
}
