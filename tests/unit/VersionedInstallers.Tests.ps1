BeforeAll {
    . (Join-Path -Path $PSScriptRoot -ChildPath '../UnitTestBootstrap.ps1')
}

Describe 'versioned installers' {
    It 'uses the expected package in <Installer>' -TestCases @(
        @{ Installer = 'Install-WUGo'; PackageId = 'GoLang.Go' }
        @{ Installer = 'Install-WUJdk'; PackageId = 'EclipseAdoptium.Temurin.25.JDK' }
        @{ Installer = 'Install-WUNodeJs'; PackageId = 'OpenJS.NodeJS' }
        @{ Installer = 'Install-WUPostgreSql'; PackageId = 'PostgreSQL.PostgreSQL.18' }
        @{ Installer = 'Install-WUPython'; PackageId = 'Python.Python.3.15' }
        @{ Installer = 'Install-WURuby'; PackageId = 'RubyInstallerTeam.RubyWithDevKit.4.0' }
    ) {
        Mock -CommandName Install-WUWingetPackage -ModuleName PSWinUtil -MockWith {}

        & $Installer -Version '1.2.3' -WhatIf -Confirm:$false

        Should -Invoke -CommandName Install-WUWingetPackage -ModuleName PSWinUtil -Exactly -Times 1 -ParameterFilter {
            $Id -eq $PackageId -and $WhatIf -and -not $Confirm -and $Version -eq '1.2.3'
        }
    }
}
