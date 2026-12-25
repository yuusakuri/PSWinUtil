BeforeAll {
    . (Join-Path -Path $PSScriptRoot -ChildPath '../UnitTestBootstrap.ps1')
}

Describe 'User font resource' {
    It 'loads a font file into the Windows session and unloads it' {
        $fixture = Get-ChildItem -LiteralPath (Join-Path -Path $env:WINDIR -ChildPath 'Fonts') -Filter '*.ttf' -File | Select-Object -First 1
        $fixture | Should -Not -BeNullOrEmpty
        $font = Join-Path -Path $TestDrive -ChildPath 'PSWinUtil-Font-Test.ttf'
        Copy-Item -LiteralPath $fixture.FullName -Destination $font

        InModuleScope -ModuleName PSWinUtil -Parameters @{ Font = $font } {
            param($Font)
            try {
                Invoke-WUUserFontResource -Action Load -Path $Font | Should -BeTrue
            } finally {
                Invoke-WUUserFontResource -Action Unload -Path $Font | Should -BeTrue
            }
        }
    }
}
