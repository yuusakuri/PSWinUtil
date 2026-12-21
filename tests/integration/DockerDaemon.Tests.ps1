BeforeAll {
    . (Join-Path -Path $PSScriptRoot -ChildPath '../UnitTestBootstrap.ps1')
}

Describe 'Docker on the Windows runner' -Skip:($env:PSWINUTIL_RUN_DOCKER_INTEGRATION -ne '1') {
    It 'lists containers with the real daemon' {
        $result = Invoke-WUNativeCommand -Command 'docker.exe' -ArgumentList @(
            'container', 'ls', '--all', '--quiet'
        ) -CaptureOutput -ErrorAction Stop
        $expected = @($result.StandardOutput | Split-WUNewLine | Where-Object { $_ })
        $actual = @(Get-WUDockerContainer -All | Select-Object -ExpandProperty ID)

        ($actual | Sort-Object) -join ',' | Should -Be (($expected | Sort-Object) -join ',')
    }

    It 'keeps a named volume under WhatIf and removes it when confirmed' {
        $name = 'pswinutil-test-' + [guid]::NewGuid().ToString('N')
        $listArguments = @('volume', 'ls', '--filter', "name=$name", '--format', '{{.Name}}')
        try {
            Invoke-WUNativeCommand -Command 'docker.exe' -ArgumentList @('volume', 'create', $name) -CaptureOutput -ErrorAction Stop | Out-Null

            Remove-WUDockerVolume -Name $name -WhatIf
            $volumes = Invoke-WUNativeCommand -Command 'docker.exe' -ArgumentList $listArguments -CaptureOutput -ErrorAction Stop
            $volumes.StandardOutput.Trim() | Should -Be $name

            Remove-WUDockerVolume -Name $name -Confirm:$false
            $volumes = Invoke-WUNativeCommand -Command 'docker.exe' -ArgumentList $listArguments -CaptureOutput -ErrorAction Stop
            $volumes.StandardOutput | Should -BeNullOrEmpty
        } finally {
            $existing = Invoke-WUNativeCommand -Command 'docker.exe' -ArgumentList $listArguments -CaptureOutput -ErrorAction Stop
            if ($existing.StandardOutput.Trim() -eq $name) {
                Invoke-WUNativeCommand -Command 'docker.exe' -ArgumentList @('volume', 'rm', $name) -CaptureOutput -ErrorAction Stop | Out-Null
            }
        }
    }
}
