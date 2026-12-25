BeforeAll {
    . (Join-Path -Path $PSScriptRoot -ChildPath '../UnitTestBootstrap.ps1')
}

Describe 'Noto Sans JP publisher download' -Tag Network, Online {
    It 'verifies and saves the pinned public font' {
        $originalLocalAppData = $env:LOCALAPPDATA
        $env:LOCALAPPDATA = $TestDrive
        Mock -CommandName Set-WURegistryProperty -ModuleName PSWinUtil
        Mock -CommandName Get-WURegistryProperty -ModuleName PSWinUtil
        Mock -CommandName Invoke-WUUserFontResource -ModuleName PSWinUtil -MockWith { $true }

        try {
            Install-WUNotoSansJp -Confirm:$false
            $font = Join-Path -Path $TestDrive -ChildPath 'Microsoft/Windows/Fonts/NotoSansJP.ttf'

            Get-Item -LiteralPath $font | Select-Object -ExpandProperty Length | Should -BeGreaterThan 1000000
            Should -Invoke -CommandName Set-WURegistryProperty -ModuleName PSWinUtil -Times 1 -Exactly -ParameterFilter {
                $Name -eq 'Noto Sans JP (TrueType)' -and $Value -eq $font
            }
        } finally {
            $env:LOCALAPPDATA = $originalLocalAppData
        }
    }
}
