BeforeAll {
    . (Join-Path -Path $PSScriptRoot -ChildPath '../UnitTestBootstrap.ps1')
}

Describe 'Microsoft Store installer packages' -Tag Network, Online {
    It 'publishes the ChatGPT product in the Microsoft Store source' {
        $arguments = @(
            'show', '--id', '9NT1R1C2HH7J', '--exact', '--source', 'msstore',
            '--accept-source-agreements', '--disable-interactivity'
        )
        $result = Invoke-WUNativeCommand -Command 'winget.exe' -ArgumentList $arguments -CaptureOutput -ErrorAction Stop

        $result.Succeeded | Should -BeTrue
        $result.StandardOutput | Should -Match '\[9NT1R1C2HH7J\]'
    }
}
