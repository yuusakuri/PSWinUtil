BeforeAll {
    . (Join-Path -Path $PSScriptRoot -ChildPath '../TestBootstrap.ps1')
}

# A fake Docker engine keeps container states and container files, so the tests read back what each command changed.
Describe 'Docker container commands' {
    BeforeEach {
        $script:Containers = @{
            web = @{ State = 'exited'; Files = @{ '/app/config.json' = '{"port":8080}' } }
            worker = @{ State = 'running'; Files = @{} }
            cache = @{ State = 'running'; Files = @{} }
        }
        $script:Interactive = [Collections.Generic.List[string]]::new()
        Mock Invoke-WUDockerCommand -ModuleName PSWinUtil {
            $separator = [array]::IndexOf($ArgumentList, '--')
            $operands = @($ArgumentList | Select-Object -Skip ($separator + 1))
            switch ($ArgumentList[1]) {
                'start' { foreach ($name in $operands) { $script:Containers[$name].State = 'running' } }
                'stop' { foreach ($name in $operands) { $script:Containers[$name].State = 'exited' } }
                'ls' { ($script:Containers.Keys | Where-Object { $script:Containers[$_].State -eq 'running' } | Sort-Object) -join "`n" }
                'cp' {
                    $source, $destination = $operands
                    if ($destination -match '^([^:]+):(/.*)$') {
                        $script:Containers[$Matches[1]].Files[$Matches[2]] = [IO.File]::ReadAllText($source)
                    } elseif ($source -match '^([^:]+):(/.*)$') {
                        [IO.File]::WriteAllText($destination, $script:Containers[$Matches[1]].Files[$Matches[2]])
                    }
                }
                'exec' { $script:Interactive.Add("exec $($ArgumentList[2..3] -join ' ') $($operands -join ' ')") }
                'logs' { $script:Interactive.Add("logs $($ArgumentList[2..4] -join ' ') $($operands -join ' ')") }
            }
        }
    }

    It 'starts and stops the selected containers' {
        Start-WUDockerContainer -Container web
        $script:Containers.web.State | Should -Be 'running'

        Stop-WUDockerContainer -Container web, worker
        $script:Containers.web.State | Should -Be 'exited'
        $script:Containers.worker.State | Should -Be 'exited'
        $script:Containers.cache.State | Should -Be 'running'
    }

    It 'stops every running container with All, and does nothing when none run' {
        Stop-WUDockerContainer -All
        @($script:Containers.Values | Where-Object { $_.State -eq 'running' }) | Should -HaveCount 0

        { Stop-WUDockerContainer -All } | Should -Not -Throw
    }

    It 'copies a file into a container and back' {
        $local = Join-Path -Path $TestDrive -ChildPath 'local settings.json'
        [IO.File]::WriteAllText($local, '{"debug":true}')
        $copy = Join-Path -Path $TestDrive -ChildPath 'copied back.json'

        Copy-WUDockerFileToContainer -Container web -ContainerPath '/app/settings.json' -LiteralPath $local
        Copy-WUDockerFileFromContainer -Container web -ContainerPath '/app/settings.json' -LiteralPath $copy

        [IO.File]::ReadAllText($copy) | Should -BeExactly '{"debug":true}'
    }

    It 'refuses a container name that docker could read as an option and a missing local file' {
        { Start-WUDockerContainer -Container '--all' } | Should -Throw
        { Copy-WUDockerFileToContainer -Container web -ContainerPath '/app/x' -LiteralPath (Join-Path -Path $TestDrive -ChildPath 'missing') } | Should -Throw
        $script:Containers.web.Files.Keys | Should -Be @('/app/config.json')
    }

    It 'opens an interactive shell and follows logs from the end' {
        Enter-WUDockerContainer -Container web
        Watch-WUDockerContainerLog -Container web -Tail 20

        $script:Interactive | Should -Be @('exec --interactive --tty web /bin/sh', 'logs --follow --tail 20 web')
    }

    It 'changes nothing with WhatIf' {
        $local = Join-Path -Path $TestDrive -ChildPath 'preview.json'
        [IO.File]::WriteAllText($local, '{}')

        Start-WUDockerContainer -Container web -WhatIf
        Stop-WUDockerContainer -All -WhatIf
        Copy-WUDockerFileToContainer -Container web -ContainerPath '/app/preview.json' -LiteralPath $local -WhatIf
        Copy-WUDockerFileFromContainer -Container web -ContainerPath '/app/config.json' -LiteralPath (Join-Path -Path $TestDrive -ChildPath 'pulled.json') -WhatIf
        Enter-WUDockerContainer -Container web -WhatIf

        $script:Containers.web.State | Should -Be 'exited'
        $script:Containers.worker.State | Should -Be 'running'
        $script:Containers.web.Files.Keys | Should -Be @('/app/config.json')
        Join-Path -Path $TestDrive -ChildPath 'pulled.json' | Should -Not -Exist
        $script:Interactive | Should -HaveCount 0
    }
}
