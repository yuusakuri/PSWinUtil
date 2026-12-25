BeforeAll {
    . (Join-Path -Path $PSScriptRoot -ChildPath '../TestBootstrap.ps1')

    # A fake docker.exe that records its arguments and the exact bytes it reads from standard input.
    $script:FakeDirectory = Join-Path -Path $TestDrive -ChildPath 'fake docker'
    New-Item -Path $script:FakeDirectory -ItemType Directory | Out-Null
    $source = @'
using System;
using System.IO;
public static class FakeDocker {
    public static int Main(string[] args) {
        string log = Environment.GetEnvironmentVariable("PSWINUTIL_FAKE_DOCKER_LOG");
        using (Stream input = Console.OpenStandardInput()) using (MemoryStream buffer = new MemoryStream()) {
            input.CopyTo(buffer);
            File.WriteAllLines(log, new[] { string.Join("|", args), BitConverter.ToString(buffer.ToArray()) });
        }
        return string.IsNullOrEmpty(Environment.GetEnvironmentVariable("PSWINUTIL_FAKE_DOCKER_FAIL")) ? 0 : 1;
    }
}
'@
    Add-Type -TypeDefinition $source -OutputAssembly (Join-Path -Path $script:FakeDirectory -ChildPath 'docker.exe') -OutputType ConsoleApplication
}

Describe 'Connect-WUDockerArtifactory' {
    BeforeEach {
        $script:SavedPath = $env:Path
        $env:Path = "$script:FakeDirectory;$env:Path"
        $env:PSWINUTIL_FAKE_DOCKER_LOG = Join-Path -Path $TestDrive -ChildPath "docker $([guid]::NewGuid()).log"
        $env:PSWINUTIL_FAKE_DOCKER_FAIL = $null
        $script:Token = [securestring]::new()
        foreach ($character in 'tok-123+/='.ToCharArray()) {
            $script:Token.AppendChar($character)
        }
    }

    AfterEach {
        $env:Path = $script:SavedPath
        Remove-Item -Path Env:PSWINUTIL_FAKE_DOCKER_LOG, Env:PSWINUTIL_FAKE_DOCKER_FAIL -ErrorAction SilentlyContinue
    }

    It 'passes the token on standard input as UTF-8 without a byte order mark' {
        Connect-WUDockerArtifactory -Registry 'example.jfrog.io' -Username 'builder' -AccessToken $script:Token

        $arguments, $standardInput = [IO.File]::ReadAllLines($env:PSWINUTIL_FAKE_DOCKER_LOG)
        $arguments | Should -BeExactly 'login|--username|builder|--password-stdin|--|example.jfrog.io'
        $expected = [Text.UTF8Encoding]::new($false).GetBytes("tok-123+/=`r`n")
        $standardInput | Should -BeExactly ([BitConverter]::ToString($expected))
    }

    It 'reports a failed sign-in' {
        $env:PSWINUTIL_FAKE_DOCKER_FAIL = '1'

        { Connect-WUDockerArtifactory -Registry 'example.jfrog.io' -Username 'builder' -AccessToken $script:Token } | Should -Throw '*exited with code 1*'
    }

    It 'starts no sign-in with WhatIf' {
        Connect-WUDockerArtifactory -Registry 'example.jfrog.io' -Username 'builder' -AccessToken $script:Token -WhatIf

        $env:PSWINUTIL_FAKE_DOCKER_LOG | Should -Not -Exist
    }
}
