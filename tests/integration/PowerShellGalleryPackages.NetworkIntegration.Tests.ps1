Describe 'PowerShell Gallery installer packages' -Tag Network, Online {
    It 'publishes <PackageName> in PSGallery' -ForEach @(
        @{ PackageName = '7Zip4Powershell' }
        @{ PackageName = 'PSScriptAnalyzer' }
        @{ PackageName = 'PSWindowsUpdate' }
    ) {
        $module = Find-Module -Name $PackageName -Repository PSGallery -ErrorAction Stop

        $module.Name | Should -Be $PackageName
        $module.Version | Should -Not -BeNullOrEmpty
    }
}
