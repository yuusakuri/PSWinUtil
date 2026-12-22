BeforeAll {
    Import-Module (Join-Path -Path $PSScriptRoot -ChildPath '../../output/PSWinUtil/PSWinUtil.psd1') -Force
}

Describe 'Windows configuration commands' {
    It 'only changes the requested power source' {
        Mock Invoke-WUNativeCommand -ModuleName PSWinUtil {}
        Disable-WUSleep -PowerSource Battery
        Should -Invoke Invoke-WUNativeCommand -ModuleName PSWinUtil -Times 1 -Exactly -ParameterFilter {
            $Command -eq 'powercfg.exe' -and ($ArgumentList -join ' ') -eq '/change standby-timeout-dc 0'
        }
    }

    It 'uses notification before download when automatic updates are disabled' {
        Mock Set-WURegistryProperty -ModuleName PSWinUtil {}
        Disable-WUAutomaticUpdate
        Should -Invoke Set-WURegistryProperty -ModuleName PSWinUtil -Times 1 -Exactly -ParameterFilter {
            $Name -eq 'AUOptions' -and $Value -eq 2 -and $Type -eq 'DWord'
        }
    }

    It 'does not update the machine policy when WhatIf is set' {
        Mock Set-WURegistryProperty -ModuleName PSWinUtil {}
        Enable-WUAutomaticLock -Seconds 300 -WhatIf
        Should -Invoke Set-WURegistryProperty -ModuleName PSWinUtil -Times 0 -Exactly
    }

    It 'removes <Selection> with the supported noninteractive JFrog command' -ForEach @(
        @{ Selection = 'every profile'; Params = @{ All = $true }; Arguments = 'config remove --quiet' }
        @{ Selection = 'one profile'; Params = @{ ServerId = 'dev' }; Arguments = 'config remove --quiet dev' }
    ) {
        Mock Invoke-WUNativeCommand -ModuleName PSWinUtil {}
        Remove-WUJfrogConfig @Params -Confirm:$false
        Should -Invoke Invoke-WUNativeCommand -ModuleName PSWinUtil -Times 1 -Exactly -ParameterFilter {
            $Command -eq 'jf.exe' -and ($ArgumentList -join ' ') -eq $Arguments
        }
    }

    It 'sets a project store from the PowerShell location' {
        $project = New-Item -Path (Join-Path $TestDrive 'pnpm project') -ItemType Directory
        $storePath = Join-Path $project.FullName 'store cache'
        Mock Invoke-WUNativeCommand -ModuleName PSWinUtil {}
        Push-Location -LiteralPath $project.FullName
        try {
            Set-WUPnpmStoreDirectory -LiteralPath './store cache' -Location Project
        } finally {
            Pop-Location
        }
        Should -Invoke Invoke-WUNativeCommand -ModuleName PSWinUtil -Times 1 -Exactly -ParameterFilter {
            $Command -eq 'pnpm.cmd' -and ($ArgumentList -join '|') -eq "--dir|$($project.FullName)|config|set|store-dir|$storePath|--location=project"
        }
    }

    It 'rejects Schannel before changing the environment' {
        $file = Join-Path $TestDrive 'test.pem'
        [IO.File]::WriteAllText($file, '-----BEGIN CERTIFICATE-----')
        Mock Invoke-WUNativeCommand -ModuleName PSWinUtil {
            [PSWinUtil.NativeCommandResult]::new($true, 0, 'curl 8.23.0 (Windows) libcurl/8.23.0 Schannel', '')
        }
        Mock Set-WUEnvironmentVariable -ModuleName PSWinUtil {}
        { Set-WUCurlCertificate -LiteralPath $file -Scope Process } | Should -Throw '*Schannel*'
        Should -Invoke Set-WUEnvironmentVariable -ModuleName PSWinUtil -Times 0 -Exactly
    }

    It 'does not remove a JFrog profile when WhatIf is set' {
        Mock Invoke-WUNativeCommand -ModuleName PSWinUtil {}
        Remove-WUJfrogConfig -ServerId 'dev' -WhatIf
        Should -Invoke Invoke-WUNativeCommand -ModuleName PSWinUtil -Times 0 -Exactly
    }
}
