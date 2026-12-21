BeforeAll {
    . (Join-Path -Path $PSScriptRoot -ChildPath '../UnitTestBootstrap.ps1')
}

Describe 'gallery installers' {
    It 'uses the expected package in <Installer>' -TestCases @(
        @{ Installer = 'Install-WU7ZipPowerShellModule'; PackageId = '7Zip4Powershell' }
        @{ Installer = 'Install-WUPSScriptAnalyzer'; PackageId = 'PSScriptAnalyzer' }
        @{ Installer = 'Install-WUPSWindowsUpdate'; PackageId = 'PSWindowsUpdate' }
    ) {
        Mock -CommandName Install-Module -ModuleName PSWinUtil -MockWith {}

        & $Installer -RequiredVersion '1.2.3'

        Should -Invoke -CommandName Install-Module -ModuleName PSWinUtil -Exactly -Times 1 -ParameterFilter {
            $Name -eq $PackageId -and $RequiredVersion -eq '1.2.3' -and $Scope -eq 'CurrentUser' -and $Repository -eq 'PSGallery'
        }

        & $Installer -WhatIf

        Should -Invoke -CommandName Install-Module -ModuleName PSWinUtil -Exactly -Times 1
    }
}
