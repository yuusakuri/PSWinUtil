BeforeAll {
    . (Join-Path -Path $PSScriptRoot -ChildPath '../UnitTestBootstrap.ps1')
}

Describe 'Microsoft Store installer packages' -Tag Network, Online {
    It 'publishes <Product> in the Microsoft Store source' -ForEach @(
        @{ Product = 'ChatGPT'; ProductId = '9NT1R1C2HH7J' }
        @{ Product = 'LINE Desktop'; ProductId = 'XPFCC4CD725961' }
    ) {
        $arguments = @(
            'show', '--id', $ProductId, '--exact', '--source', 'msstore',
            '--accept-source-agreements', '--disable-interactivity'
        )
        $result = Invoke-WUNativeCommand -Command 'winget.exe' -ArgumentList $arguments -CaptureOutput -ErrorAction Stop

        $result.Succeeded | Should -BeTrue
        $result.StandardOutput | Should -Match ([regex]::Escape("[$ProductId]"))
    }
}
