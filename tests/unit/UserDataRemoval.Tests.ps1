BeforeAll {
    . (Join-Path -Path $PSScriptRoot -ChildPath '../TestBootstrap.ps1')
}

Describe 'Remove-WUVisualStudioCodeUserData' {
    BeforeEach {
        $script:SavedAppData = $env:APPDATA
        $env:APPDATA = Join-Path -Path $TestDrive -ChildPath "AppData $([guid]::NewGuid())"
        foreach ($productName in 'Code', 'Code - Insiders') {
            $userDirectory = Join-Path -Path $env:APPDATA -ChildPath "$productName/User"
            New-Item -Path $userDirectory -ItemType Directory -Force | Out-Null
            [IO.File]::WriteAllText((Join-Path -Path $userDirectory -ChildPath 'settings.json'), '{}')
        }
        $script:RunningProcess = $null
        Mock Get-Process -ModuleName PSWinUtil { if ($Name -eq $script:RunningProcess) { [pscustomobject]@{ Name = $Name } } }
    }

    AfterEach {
        $env:APPDATA = $script:SavedAppData
    }

    It 'removes only the <Product> user data' -ForEach @(
        @{ Product = 'Code'; Other = 'Code - Insiders'; Insiders = $false }
        @{ Product = 'Code - Insiders'; Other = 'Code'; Insiders = $true }
    ) {
        Remove-WUVisualStudioCodeUserData -Insiders:$Insiders -Confirm:$false

        Join-Path -Path $env:APPDATA -ChildPath $Product | Should -Not -Exist
        Join-Path -Path $env:APPDATA -ChildPath "$Other/User/settings.json" | Should -Exist
    }

    It 'keeps the user data while VS Code is running' {
        $script:RunningProcess = 'Code'

        { Remove-WUVisualStudioCodeUserData -Confirm:$false } | Should -Throw '*Close Code*'
        Join-Path -Path $env:APPDATA -ChildPath 'Code/User/settings.json' | Should -Exist
    }

    It 'refuses a directory link and keeps the linked directory' {
        $outside = Join-Path -Path $TestDrive -ChildPath "linked data $([guid]::NewGuid())"
        Move-Item -LiteralPath (Join-Path -Path $env:APPDATA -ChildPath 'Code') -Destination $outside
        New-Item -Path (Join-Path -Path $env:APPDATA -ChildPath 'Code') -ItemType Junction -Value $outside | Out-Null

        { Remove-WUVisualStudioCodeUserData -Confirm:$false } | Should -Throw '*reparse point*'
        Join-Path -Path $outside -ChildPath 'User/settings.json' | Should -Exist
    }

    It 'succeeds without user data' {
        Remove-Item -LiteralPath (Join-Path -Path $env:APPDATA -ChildPath 'Code') -Recurse -Force

        { Remove-WUVisualStudioCodeUserData -Confirm:$false } | Should -Not -Throw
    }

    It 'removes nothing with WhatIf' {
        Remove-WUVisualStudioCodeUserData -WhatIf

        Join-Path -Path $env:APPDATA -ChildPath 'Code/User/settings.json' | Should -Exist
    }
}

Describe 'Remove-WUAndroidEmulator' {
    BeforeEach {
        # A fake SDK: avdmanager removes a device from the list, and adb reports which device each emulator runs.
        $script:Avds = [Collections.Generic.List[string]]::new([string[]]@('Pixel_API_35', 'Tablet_API_35'))
        $script:Running = @{ 'emulator-5554' = 'Tablet_API_35' }
        Mock Get-WUConnectedAndroidDevice -ModuleName PSWinUtil {
            foreach ($serial in $script:Running.Keys) { [pscustomobject]@{ Serial = $serial; State = 'device' } }
            [pscustomobject]@{ Serial = 'R58M12345'; State = 'device' }
        }
        Mock Invoke-WUAdbCommand -ModuleName PSWinUtil {
            [PSWinUtil.NativeCommandResult]::new($true, 0, "$($script:Running[$Serial])`r`nOK", '')
        }
        Mock Invoke-WUNativeCommand -ModuleName PSWinUtil -ParameterFilter { $Command -eq 'avdmanager.bat' } {
            [void]$script:Avds.Remove($ArgumentList[-1])
            [PSWinUtil.NativeCommandResult]::new($true, 0, '', '')
        }
    }

    It 'deletes a virtual device that is not running' {
        Remove-WUAndroidEmulator -Name 'Pixel_API_35' -Confirm:$false

        $script:Avds | Should -Be @('Tablet_API_35')
    }

    It 'keeps a virtual device that an emulator is running' {
        { Remove-WUAndroidEmulator -Name 'Tablet_API_35' -Confirm:$false } | Should -Throw '*Stop the running Android emulator*'
        $script:Avds | Should -Contain 'Tablet_API_35'
    }

    It 'rejects a name that avdmanager could read as an option' {
        { Remove-WUAndroidEmulator -Name '-all' -Confirm:$false } | Should -Throw
        $script:Avds | Should -HaveCount 2
    }

    It 'deletes nothing with WhatIf' {
        Remove-WUAndroidEmulator -Name 'Pixel_API_35' -WhatIf

        $script:Avds | Should -HaveCount 2
    }
}

Describe 'Import-WUCertificateAuthority' {
    BeforeAll {
        function Write-TestCertificateFile {
            param([bool]$CertificateAuthority, [string]$Name)

            $key = [Security.Cryptography.RSA]::Create(2048)
            try {
                $request = [Security.Cryptography.X509Certificates.CertificateRequest]::new(
                    "CN=PSWinUtil Test $Name",
                    $key,
                    [Security.Cryptography.HashAlgorithmName]::SHA256,
                    [Security.Cryptography.RSASignaturePadding]::Pkcs1
                )
                $request.CertificateExtensions.Add(
                    [Security.Cryptography.X509Certificates.X509BasicConstraintsExtension]::new($CertificateAuthority, $false, 0, $true)
                )
                $certificate = $request.CreateSelfSigned([DateTimeOffset]::UtcNow.AddDays(-1), [DateTimeOffset]::UtcNow.AddDays(1))
                try {
                    $path = Join-Path -Path $TestDrive -ChildPath "$Name.cer"
                    [IO.File]::WriteAllBytes($path, $certificate.Export([Security.Cryptography.X509Certificates.X509ContentType]::Cert))
                    [pscustomobject]@{ Path = $path; Thumbprint = $certificate.Thumbprint }
                } finally {
                    $certificate.Dispose()
                }
            } finally {
                $key.Dispose()
            }
        }

        function Get-TestRootThumbprint {
            $store = [Security.Cryptography.X509Certificates.X509Store]::new('Root', 'CurrentUser')
            try {
                $store.Open([Security.Cryptography.X509Certificates.OpenFlags]::ReadOnly)
                @($store.Certificates | ForEach-Object { $_.Thumbprint })
            } finally {
                $store.Dispose()
            }
        }

        $script:Authority = Write-TestCertificateFile -CertificateAuthority $true -Name 'authority'
        $script:Leaf = Write-TestCertificateFile -CertificateAuthority $false -Name 'leaf'
        $script:NotCertificate = Join-Path -Path $TestDrive -ChildPath 'not-a-certificate.cer'
        [IO.File]::WriteAllText($script:NotCertificate, 'not a certificate')
    }

    # These cases must fail before the store opens: adding a root certificate for the current user shows a Windows dialog.
    It 'refuses <Case> without changing the trusted root store' -ForEach @(
        @{ Case = 'a certificate that is not a CA'; File = 'Leaf'; Thumbprint = $null; Message = '*not a CA certificate*' }
        @{ Case = 'a CA certificate with another thumbprint'; File = 'Authority'; Thumbprint = ('0' * 40); Message = '*thumbprint does not match*' }
        @{ Case = 'a file that is not a certificate'; File = 'NotCertificate'; Thumbprint = $null; Message = '*single public certificate*' }
    ) {
        $path = if ($File -eq 'NotCertificate') { $script:NotCertificate } else { (Get-Variable -Name $File -Scope Script -ValueOnly).Path }
        $parameters = @{ LiteralPath = $path; Confirm = $false }
        if ($Thumbprint) { $parameters.ExpectedThumbprint = $Thumbprint }
        $before = Get-TestRootThumbprint

        { Import-WUCertificateAuthority @parameters } | Should -Throw $Message
        Get-TestRootThumbprint | Should -Be $before
    }

    It 'imports nothing with WhatIf' {
        Import-WUCertificateAuthority -LiteralPath $script:Authority.Path -WhatIf

        Get-TestRootThumbprint | Should -Not -Contain $script:Authority.Thumbprint
    }
}
