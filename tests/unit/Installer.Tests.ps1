BeforeAll {
    $script:InstallerPath = Join-Path -Path $PSScriptRoot -ChildPath '../../install.ps1'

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
        $script:PackagePaths["https://example.test/PSWinUtil-$Version.zip"] = $archivePath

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
        $script:PackagePaths = @{}
        $script:Releases = @()
        $script:ModulePath = Join-Path -Path $TestDrive -ChildPath ([guid]::NewGuid().ToString('N'))
        Mock Invoke-RestMethod { $script:Releases }
        Mock Invoke-WebRequest { Copy-Item -LiteralPath $script:PackagePaths[$Uri] -Destination $OutFile }
    }

    It 'installs the newest stable release package for the current user' {
        $script:Releases = @(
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

    It 'installs the newest preview when previews are requested' {
        $script:Releases = @(
            Get-TestRelease -Version '2.0.0-preview1' -PublishedAt '2027-01-01T00:00:00Z' -Prerelease -Asset (Write-TestReleasePackage -Version '2.0.0-preview1')
        )

        & $script:InstallerPath -Prerelease -ModulePath $script:ModulePath 3>$null | Out-Null

        $manifest = Import-PowerShellDataFile -LiteralPath (Join-Path -Path $script:ModulePath -ChildPath 'PSWinUtil/2.0.0/PSWinUtil.psd1')
        $manifest.PrivateData.PSData.Prerelease | Should -Be 'preview1'
    }

    It 'asks for previews when no stable release package exists' {
        $script:Releases = @(
            Get-TestRelease -Version '2.0.0-preview1' -PublishedAt '2027-01-01T00:00:00Z' -Prerelease -Asset (Write-TestReleasePackage -Version '2.0.0-preview1')
        )

        { & $script:InstallerPath -ModulePath $script:ModulePath 3>$null } | Should -Throw '*-Prerelease*'
        Test-Path -LiteralPath (Join-Path -Path $script:ModulePath -ChildPath 'PSWinUtil/2.0.0') | Should -BeFalse
    }

    It 'replaces an installed copy of the same version when run again' {
        $script:Releases = @(
            Get-TestRelease -Version '2.0.0' -PublishedAt '2027-01-01T00:00:00Z' -Asset (Write-TestReleasePackage -Version '2.0.0' -Content 'first')
        )
        & $script:InstallerPath -ModulePath $script:ModulePath 3>$null | Out-Null
        $script:Releases = @(
            Get-TestRelease -Version '2.0.0' -PublishedAt '2027-01-01T00:00:00Z' -Asset (Write-TestReleasePackage -Version '2.0.0' -Content 'second')
        )

        & $script:InstallerPath -ModulePath $script:ModulePath 3>$null | Out-Null

        [IO.File]::ReadAllText((Join-Path -Path $script:ModulePath -ChildPath 'PSWinUtil/2.0.0/PSWinUtil.psm1')) | Should -Be '# second'
        @(Get-ChildItem -LiteralPath (Join-Path -Path $script:ModulePath -ChildPath 'PSWinUtil') -Force).Name | Should -Be @('2.0.0')
    }

    It 'keeps the installed copy when the downloaded package does not match its digest' {
        $script:Releases = @(
            Get-TestRelease -Version '2.0.0' -PublishedAt '2027-01-01T00:00:00Z' -Asset (Write-TestReleasePackage -Version '2.0.0' -Content 'first')
        )
        & $script:InstallerPath -ModulePath $script:ModulePath 3>$null | Out-Null
        $asset = Write-TestReleasePackage -Version '2.0.0' -Content 'second'
        $asset.digest = 'sha256:' + ('0' * 64)
        $script:Releases = @(Get-TestRelease -Version '2.0.0' -PublishedAt '2027-01-01T00:00:00Z' -Asset $asset)

        { & $script:InstallerPath -ModulePath $script:ModulePath 3>$null } | Should -Throw '*SHA-256*'
        [IO.File]::ReadAllText((Join-Path -Path $script:ModulePath -ChildPath 'PSWinUtil/2.0.0/PSWinUtil.psm1')) | Should -Be '# first'
        @(Get-ChildItem -LiteralPath (Join-Path -Path $script:ModulePath -ChildPath 'PSWinUtil') -Force).Name | Should -Be @('2.0.0')
    }

    It 'rejects a package whose module version differs from the release' {
        $asset = Write-TestReleasePackage -Version '2.0.0'
        $script:PackagePaths['https://example.test/PSWinUtil-2.0.1.zip'] = $script:PackagePaths[$asset.browser_download_url]
        $asset.name = 'PSWinUtil-2.0.1.zip'
        $asset.browser_download_url = 'https://example.test/PSWinUtil-2.0.1.zip'
        $script:Releases = @(Get-TestRelease -Version '2.0.1' -PublishedAt '2027-01-01T00:00:00Z' -Asset $asset)

        { & $script:InstallerPath -ModulePath $script:ModulePath 3>$null } | Should -Throw '*contains PSWinUtil 2.0.0, not 2.0.1*'
        @(Get-ChildItem -LiteralPath (Join-Path -Path $script:ModulePath -ChildPath 'PSWinUtil') -Force).Count | Should -Be 0
    }

    It 'rejects an invalid version before installing anything' {
        { & $script:InstallerPath -Version 'latest' -ModulePath $script:ModulePath 3>$null } | Should -Throw '*Invalid PSWinUtil version*'
        Test-Path -LiteralPath $script:ModulePath | Should -BeFalse
    }

    It 'keeps the previous installation when it cannot be restored after a failed replacement' {
        $script:Releases = @(
            Get-TestRelease -Version '2.0.0' -PublishedAt '2027-01-01T00:00:00Z' -Asset (Write-TestReleasePackage -Version '2.0.0' -Content 'first')
        )
        & $script:InstallerPath -ModulePath $script:ModulePath 3>$null | Out-Null
        $script:Releases = @(
            Get-TestRelease -Version '2.0.0' -PublishedAt '2027-01-01T00:00:00Z' -Asset (Write-TestReleasePackage -Version '2.0.0' -Content 'second')
        )
        Mock Move-Item { throw 'The directory is locked.' } -ParameterFilter { $Destination -like '*2.0.0' }

        { & $script:InstallerPath -ModulePath $script:ModulePath 3>$null } | Should -Throw '*previous installation is kept in*'
        $backup = @(Get-ChildItem -LiteralPath (Join-Path -Path $script:ModulePath -ChildPath 'PSWinUtil') -Force -Filter '.previous-*')
        $backup.Count | Should -Be 1
        [IO.File]::ReadAllText((Join-Path -Path $backup[0].FullName -ChildPath 'PSWinUtil.psm1')) | Should -Be '# first'
    }
}
