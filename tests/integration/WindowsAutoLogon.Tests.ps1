$isAdministrator = ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole(
    [Security.Principal.WindowsBuiltInRole]::Administrator
)
$runDestructiveIntegration = $isAdministrator -and $env:PSWINUTIL_RUN_AUTOLOGON_INTEGRATION -eq '1'

BeforeAll {
    . (Join-Path -Path $PSScriptRoot -ChildPath '../TestBootstrap.ps1')

    $script:WinlogonPath = 'Registry::HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Winlogon'
}

Describe 'Windows auto logon commands' {
    It 'gets auto logon state without exposing a password' {
        $result = Get-WUWindowsAutoLogon

        $result.Enabled | Should -BeOfType ([bool])
        $result.PSObject.TypeNames | Should -Contain 'PSWinUtil.WindowsAutoLogon'
        $result.PSObject.Properties.Name | Should -Not -Contain 'Password'
        $result.PSObject.Properties.Name | Should -Not -Contain 'Secret'
    }

    It 'sets and removes auto logon data in a dedicated test environment' -Skip:(-not $runDestructiveIntegration) {
        # The runner image signs in automatically with a plain-text DefaultPassword, which the test restores afterwards.
        $propertyNames = @('AutoAdminLogon', 'DefaultUserName', 'DefaultDomainName', 'DefaultPassword')
        $savedProperties = @{}
        foreach ($propertyName in $propertyNames) {
            $savedProperties[$propertyName] = Get-WURegistryProperty -Path $script:WinlogonPath -Name $propertyName
        }
        $password = [securestring]::new()
        foreach ($character in ('PSWinUtil_' + [guid]::NewGuid().ToString('N')).ToCharArray()) {
            $password.AppendChar($character)
        }
        $password.MakeReadOnly()

        try {
            $parameters = @{
                UserName = 'PSWinUtilIntegrationUser'
                Password = $password
                Domain = 'PSWINUTIL'
                PassThru = $true
            }
            $enabledState = Enable-WUWindowsAutoLogon @parameters
            $enabledState.Enabled | Should -BeTrue
            $enabledState.UserName | Should -Be 'PSWinUtilIntegrationUser'
            $enabledState.Domain | Should -Be 'PSWINUTIL'
            Get-WURegistryProperty -Path $script:WinlogonPath -Name 'DefaultPassword' |
                Should -BeNullOrEmpty

            $disabledState = Disable-WUWindowsAutoLogon -PassThru
            $disabledState.Enabled | Should -BeFalse
            $disabledState.UserName | Should -BeNullOrEmpty
            $disabledState.Domain | Should -BeNullOrEmpty
            { Disable-WUWindowsAutoLogon } | Should -Not -Throw
        } finally {
            $passwordCleanupError = $null
            try {
                InModuleScope -ModuleName PSWinUtil {
                    Set-WUAutoLogonPassword -Password $null
                }
            } catch {
                $passwordCleanupError = $_
            } finally {
                foreach ($propertyName in $propertyNames) {
                    $savedProperty = $savedProperties[$propertyName]
                    if ($null -eq $savedProperty) {
                        Remove-WURegistryProperty -Path $script:WinlogonPath -Name $propertyName
                        continue
                    }
                    $restoreParameters = @{
                        Path = $script:WinlogonPath
                        Name = $propertyName
                        Value = $savedProperty.Value
                        Type = $savedProperty.Type
                    }
                    Set-WURegistryProperty @restoreParameters
                }
            }
            if ($null -ne $passwordCleanupError) {
                throw $passwordCleanupError
            }
        }
    }
}
