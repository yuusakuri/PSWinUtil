BeforeAll {
    $script:InstallerPath = Join-Path -Path $PSScriptRoot -ChildPath '../../install.ps1'

    # Mock bodies run in the installer's script scope, so the release fixtures are passed through TestDrive files.
    function Write-TestReleaseList {
        param(
            [Parameter(Mandatory = $true)]
            [object[]]$Release
        )

        Export-Clixml -LiteralPath (Join-Path -Path $TestDrive -ChildPath 'releases.xml') -InputObject $Release
    }

    function Write-TestReleasePackage {
        param(
            [Parameter(Mandatory = $true)]
            [string]$Version,

            [string]$Content = 'package'
        )

        $moduleVersion, $label = $Version -split '-', 2
        $packageDirectory = Join-Path -Path $TestDrive -ChildPath ([guid]::NewGuid().ToString('N'))
        $moduleDirectory = Join-Path -Path $packageDirectory -ChildPath 'PSWinUtil'
        New-Item -Path $moduleDirectory -ItemType Directory -Force | Out-Null
        [IO.File]::WriteAllText((Join-Path -Path $moduleDirectory -ChildPath 'PSWinUtil.psm1'), "# $Content")
        $prerelease = if ($label) { "Prerelease = '$label'" } else { '' }
        $manifest = @"
@{
    RootModule = 'PSWinUtil.psm1'
    ModuleVersion = '$moduleVersion'
    GUID = '6f40cb9e-34a3-4d2d-9f47-2a2d3c5e3b10'
    PrivateData = @{
        PSData = @{
            $prerelease
        }
    }
}
"@
        [IO.File]::WriteAllText((Join-Path -Path $moduleDirectory -ChildPath 'PSWinUtil.psd1'), $manifest)
        $archivePath = Join-Path -Path $packageDirectory -ChildPath "PSWinUtil-$Version.zip"
        Compress-Archive -LiteralPath $moduleDirectory -DestinationPath $archivePath
        $packagesDirectory = Join-Path -Path $TestDrive -ChildPath 'packages'
        New-Item -Path $packagesDirectory -ItemType Directory -Force | Out-Null
        Copy-Item -LiteralPath $archivePath -Destination $packagesDirectory -Force

        [pscustomobject]@{
            name = "PSWinUtil-$Version.zip"
            browser_download_url = "https://example.test/PSWinUtil-$Version.zip"
            digest = 'sha256:' + (Get-FileHash -LiteralPath $archivePath -Algorithm SHA256).Hash.ToLowerInvariant()
        }
    }

    function Get-TestRelease {
        param(
            [Parameter(Mandatory = $true)]
            [string]$Version,

            [Parameter(Mandatory = $true)]
            [string]$PublishedAt,

            [object[]]$Asset = @(),

            [switch]$Prerelease,

            [switch]$Draft
        )

        [pscustomobject]@{
            tag_name = "v$Version"
            prerelease = [bool]$Prerelease
            draft = [bool]$Draft
            published_at = $PublishedAt
            assets = $Asset
        }
    }
}

Describe 'PSWinUtil installer' {
    BeforeEach {
        $script:ModulePath = Join-Path -Path $TestDrive -ChildPath ([guid]::NewGuid().ToString('N'))
        Mock Invoke-RestMethod { Import-Clixml -LiteralPath 'TestDrive:\releases.xml' }
        Mock Invoke-WebRequest { Copy-Item -LiteralPath ('TestDrive:\packages\' + ([uri]$Uri).Segments[-1]) -Destination $OutFile }
    }

    It 'installs the newest stable release package for the current user' {
        Write-TestReleaseList -Release @(
            Get-TestRelease -Version '2.1.0-preview1' -PublishedAt '2027-03-01T00:00:00Z' -Prerelease -Asset (Write-TestReleasePackage -Version '2.1.0-preview1')
            Get-TestRelease -Version '2.0.1' -PublishedAt '2027-02-01T00:00:00Z' -Draft -Asset (Write-TestReleasePackage -Version '2.0.1')
            Get-TestRelease -Version '2.0.0' -PublishedAt '2027-01-01T00:00:00Z' -Asset (Write-TestReleasePackage -Version '2.0.0')
            Get-TestRelease -Version '1.6.9' -PublishedAt '2021-07-30T00:00:00Z'
        )

        $message = & $script:InstallerPath -ModulePath $script:ModulePath 3>$null

        $manifest = Import-PowerShellDataFile -LiteralPath (Join-Path -Path $script:ModulePath -ChildPath 'PSWinUtil/2.0.0/PSWinUtil.psd1')
        $manifest.ModuleVersion | Should -Be '2.0.0'
        @(Get-ChildItem -LiteralPath (Join-Path -Path $script:ModulePath -ChildPath 'PSWinUtil') -Force).Name | Should -Be @('2.0.0')
        $message | Should -Match '^PSWinUtil 2\.0\.0 was installed in '
    }

    It 'uses <Expected> when the session starts with <Initial>' -ForEach @(
        @{ Initial = 'SystemDefault'; Expected = 'SystemDefault' }
        @{ Initial = 'Ssl3, Tls'; Expected = 'Tls12' }
        @{ Initial = 'Tls, Tls11, Tls12'; Expected = 'Tls12' }
    ) {
        $protocol = [Net.ServicePointManager]::SecurityProtocol
        try {
            [Net.ServicePointManager]::SecurityProtocol = $Initial

            { & $script:InstallerPath -Version 'latest' -ModulePath $script:ModulePath 3>$null } | Should -Throw '*Invalid PSWinUtil version*'

            [Net.ServicePointManager]::SecurityProtocol | Should -Be $Expected
        } finally {
            [Net.ServicePointManager]::SecurityProtocol = $protocol
        }
    }

    It 'installs the newest preview when previews are requested' {
        Write-TestReleaseList -Release @(
            Get-TestRelease -Version '2.0.0-preview1' -PublishedAt '2027-01-01T00:00:00Z' -Prerelease -Asset (Write-TestReleasePackage -Version '2.0.0-preview1')
        )

        & $script:InstallerPath -Prerelease -ModulePath $script:ModulePath 3>$null | Out-Null

        $manifest = Import-PowerShellDataFile -LiteralPath (Join-Path -Path $script:ModulePath -ChildPath 'PSWinUtil/2.0.0/PSWinUtil.psd1')
        $manifest.PrivateData.PSData.Prerelease | Should -Be 'preview1'
    }

    It 'asks for previews when no stable release package exists' {
        Write-TestReleaseList -Release @(
            Get-TestRelease -Version '2.0.0-preview1' -PublishedAt '2027-01-01T00:00:00Z' -Prerelease -Asset (Write-TestReleasePackage -Version '2.0.0-preview1')
        )

        { & $script:InstallerPath -ModulePath $script:ModulePath 3>$null } | Should -Throw '*-Prerelease*'
        Test-Path -LiteralPath (Join-Path -Path $script:ModulePath -ChildPath 'PSWinUtil/2.0.0') | Should -BeFalse
    }

    It 'replaces an installed copy of the same version when run again' {
        Write-TestReleaseList -Release @(
            Get-TestRelease -Version '2.0.0' -PublishedAt '2027-01-01T00:00:00Z' -Asset (Write-TestReleasePackage -Version '2.0.0' -Content 'first')
        )
        & $script:InstallerPath -ModulePath $script:ModulePath 3>$null | Out-Null
        Write-TestReleaseList -Release @(
            Get-TestRelease -Version '2.0.0' -PublishedAt '2027-01-01T00:00:00Z' -Asset (Write-TestReleasePackage -Version '2.0.0' -Content 'second')
        )

        & $script:InstallerPath -ModulePath $script:ModulePath 3>$null | Out-Null

        [IO.File]::ReadAllText((Join-Path -Path $script:ModulePath -ChildPath 'PSWinUtil/2.0.0/PSWinUtil.psm1')) | Should -Be '# second'
        @(Get-ChildItem -LiteralPath (Join-Path -Path $script:ModulePath -ChildPath 'PSWinUtil') -Force).Name | Should -Be @('2.0.0')
    }

    It 'keeps the installed copy when the downloaded package does not match its digest' {
        Write-TestReleaseList -Release @(
            Get-TestRelease -Version '2.0.0' -PublishedAt '2027-01-01T00:00:00Z' -Asset (Write-TestReleasePackage -Version '2.0.0' -Content 'first')
        )
        & $script:InstallerPath -ModulePath $script:ModulePath 3>$null | Out-Null
        $asset = Write-TestReleasePackage -Version '2.0.0' -Content 'second'
        $asset.digest = 'sha256:' + ('0' * 64)
        Write-TestReleaseList -Release @(Get-TestRelease -Version '2.0.0' -PublishedAt '2027-01-01T00:00:00Z' -Asset $asset)

        { & $script:InstallerPath -ModulePath $script:ModulePath 3>$null } | Should -Throw '*SHA-256*'
        [IO.File]::ReadAllText((Join-Path -Path $script:ModulePath -ChildPath 'PSWinUtil/2.0.0/PSWinUtil.psm1')) | Should -Be '# first'
        @(Get-ChildItem -LiteralPath (Join-Path -Path $script:ModulePath -ChildPath 'PSWinUtil') -Force).Name | Should -Be @('2.0.0')
    }

    It 'rejects a package whose module version differs from the release' {
        $asset = Write-TestReleasePackage -Version '2.0.0'
        Copy-Item -LiteralPath (Join-Path -Path $TestDrive -ChildPath 'packages/PSWinUtil-2.0.0.zip') -Destination (Join-Path -Path $TestDrive -ChildPath 'packages/PSWinUtil-2.0.1.zip')
        $asset.name = 'PSWinUtil-2.0.1.zip'
        $asset.browser_download_url = 'https://example.test/PSWinUtil-2.0.1.zip'
        Write-TestReleaseList -Release @(Get-TestRelease -Version '2.0.1' -PublishedAt '2027-01-01T00:00:00Z' -Asset $asset)

        { & $script:InstallerPath -ModulePath $script:ModulePath 3>$null } | Should -Throw '*contains PSWinUtil 2.0.0, not 2.0.1*'
        @(Get-ChildItem -LiteralPath (Join-Path -Path $script:ModulePath -ChildPath 'PSWinUtil') -Force).Count | Should -Be 0
    }

    It 'rejects an invalid version before installing anything' {
        { & $script:InstallerPath -Version 'latest' -ModulePath $script:ModulePath 3>$null } | Should -Throw '*Invalid PSWinUtil version*'
        Test-Path -LiteralPath $script:ModulePath | Should -BeFalse
    }

    It 'keeps the previous installation when it cannot be restored after a failed replacement' {
        Write-TestReleaseList -Release @(
            Get-TestRelease -Version '2.0.0' -PublishedAt '2027-01-01T00:00:00Z' -Asset (Write-TestReleasePackage -Version '2.0.0' -Content 'first')
        )
        & $script:InstallerPath -ModulePath $script:ModulePath 3>$null | Out-Null
        Write-TestReleaseList -Release @(
            Get-TestRelease -Version '2.0.0' -PublishedAt '2027-01-01T00:00:00Z' -Asset (Write-TestReleasePackage -Version '2.0.0' -Content 'second')
        )
        # Pester also intercepts module-qualified calls, so the default mock moves the directory with .NET.
        Mock Move-Item { [IO.Directory]::Move($LiteralPath, $Destination) }
        Mock Move-Item { throw 'The directory is locked.' } -ParameterFilter { $Destination -like '*2.0.0' }

        { & $script:InstallerPath -ModulePath $script:ModulePath 3>$null } | Should -Throw '*previous installation is kept in*'
        $backup = @(Get-ChildItem -LiteralPath (Join-Path -Path $script:ModulePath -ChildPath 'PSWinUtil') -Force -Filter '.previous-*')
        $backup.Count | Should -Be 1
        [IO.File]::ReadAllText((Join-Path -Path $backup[0].FullName -ChildPath 'PSWinUtil.psm1')) | Should -Be '# first'
    }
}

Describe 'PSWinUtil installer execution policy warning' {
    BeforeAll {
        Write-TestReleaseList -Release @(
            Get-TestRelease -Version '2.0.0' -PublishedAt '2027-01-01T00:00:00Z' -Asset (Write-TestReleasePackage -Version '2.0.0')
        )
    }

    BeforeEach {
        Mock Invoke-RestMethod { Import-Clixml -LiteralPath 'TestDrive:\releases.xml' }
        Mock Invoke-WebRequest { Copy-Item -LiteralPath ('TestDrive:\packages\' + ([uri]$Uri).Segments[-1]) -Destination $OutFile }
        Mock Get-ExecutionPolicy {
            $policies = Import-Clixml -LiteralPath 'TestDrive:\policies.xml'
            if ($policies.ContainsKey([string]$Scope)) { $policies[[string]$Scope] } else { 'Undefined' }
        }
        Mock Get-CimInstance { [pscustomobject]@{ ProductType = Get-Content -LiteralPath 'TestDrive:\product-type.txt' } }
    }

    # New windows take the first defined policy in this order: MachinePolicy, UserPolicy, CurrentUser, LocalMachine.
    # The Process scope belongs to the installer's window only, and an undefined policy falls back to the edition default.
    It 'warns <Expected> for <Name>' -ForEach @(
        @{ Name = 'a client with no policy set'; Policies = @{}; ProductType = 1; Expected = 'Restricted' }
        @{ Name = 'a server with no policy set'; Policies = @{}; ProductType = 3; Expected = 'nothing' }
        @{ Name = 'Default on a client'; Policies = @{ LocalMachine = 'Default' }; ProductType = 1; Expected = 'Restricted' }
        @{ Name = 'Restricted for the machine and RemoteSigned for the user'; Policies = @{ LocalMachine = 'Restricted'; CurrentUser = 'RemoteSigned' }; ProductType = 1; Expected = 'nothing' }
        @{ Name = 'AllSigned for the user'; Policies = @{ CurrentUser = 'AllSigned'; LocalMachine = 'RemoteSigned' }; ProductType = 1; Expected = 'AllSigned' }
        @{ Name = 'Unrestricted for the user'; Policies = @{ CurrentUser = 'Unrestricted' }; ProductType = 1; Expected = 'nothing' }
        @{ Name = 'Bypass for the user'; Policies = @{ CurrentUser = 'Bypass' }; ProductType = 1; Expected = 'nothing' }
        @{ Name = 'Bypass only for the installer window'; Policies = @{ Process = 'Bypass' }; ProductType = 1; Expected = 'Restricted' }
        @{ Name = 'AllSigned from computer Group Policy'; Policies = @{ MachinePolicy = 'AllSigned'; CurrentUser = 'RemoteSigned' }; ProductType = 1; Expected = 'Group Policy AllSigned' }
        @{ Name = 'Restricted from user Group Policy'; Policies = @{ UserPolicy = 'Restricted'; CurrentUser = 'Bypass' }; ProductType = 1; Expected = 'Group Policy Restricted' }
        @{ Name = 'RemoteSigned from Group Policy over a Restricted user policy'; Policies = @{ MachinePolicy = 'RemoteSigned'; CurrentUser = 'Restricted' }; ProductType = 1; Expected = 'nothing' }
    ) {
        Export-Clixml -LiteralPath (Join-Path -Path $TestDrive -ChildPath 'policies.xml') -InputObject $Policies
        Set-Content -LiteralPath (Join-Path -Path $TestDrive -ChildPath 'product-type.txt') -Value $ProductType
        $modulePath = Join-Path -Path $TestDrive -ChildPath ([guid]::NewGuid().ToString('N'))

        # The test directory is not in PSModulePath, so that warning is left out.
        $output = & $script:InstallerPath -ModulePath $modulePath 3>&1
        $warnings = @($output | Where-Object { $_ -is [Management.Automation.WarningRecord] } | ForEach-Object { $_.Message } | Where-Object { $_ -like '*execution policy*' })

        Test-Path -LiteralPath (Join-Path -Path $modulePath -ChildPath 'PSWinUtil/2.0.0/PSWinUtil.psd1') | Should -BeTrue
        switch -Wildcard ($Expected) {
            'nothing' {
                $warnings.Count | Should -Be 0
            }
            'Group Policy *' {
                $warnings.Count | Should -Be 1
                $warnings[0] | Should -BeLike "Group Policy sets the execution policy to $($Expected.Split(' ')[-1])*ask your administrator*"
            }
            default {
                $warnings.Count | Should -Be 1
                $warnings[0] | Should -BeLike "The execution policy $Expected prevents*Set-ExecutionPolicy -Scope CurrentUser -ExecutionPolicy RemoteSigned*"
            }
        }
    }
}
