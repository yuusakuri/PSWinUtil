BeforeAll {
    . (Join-Path -Path $PSScriptRoot -ChildPath '../UnitTestBootstrap.ps1')
}

Describe 'Development tool version catalogs' -Tag Network, Online {
    It 'finds a published RubyInstaller version with a numeric revision' {
        Get-WURubyVersion -Latest | Should -Match '^[0-9]+(?:\.[0-9]+)+-[0-9]+$'
    }
}
