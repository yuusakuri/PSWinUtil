$isAdministrator = ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole(
    [Security.Principal.WindowsBuiltInRole]::Administrator
)
# These tests change the machine and user execution policies, Group Policy, and the user's module directory.
$runPolicyIntegration = $isAdministrator -and $env:PSWINUTIL_RUN_EXECUTION_POLICY_INTEGRATION -eq '1'

BeforeAll {
    $repositoryRoot = Split-Path -Path (Split-Path -Path $PSScriptRoot -Parent) -Parent
    $script:InstallerPath = Join-Path -Path $repositoryRoot -ChildPath 'install.ps1'
    $builtModule = Join-Path -Path $repositoryRoot -ChildPath 'output/PSWinUtil'
    $manifest = Import-PowerShellDataFile -LiteralPath (Join-Path -Path $builtModule -ChildPath 'PSWinUtil.psd1')
    $script:ModuleVersion = [string]$manifest.ModuleVersion
    $label = [string]$manifest.PrivateData.PSData.Prerelease
    $version = if ($label) { "$script:ModuleVersion-$label" } else { $script:ModuleVersion }

    # The release package is the built module, as dev.ps1 release attaches it to a GitHub release.
    $script:PackagePath = Join-Path -Path $TestDrive -ChildPath "PSWinUtil-$version.zip"
    # Compress-Archive cannot read PSWinUtil.Native.dll while the test session has the module loaded, so the files are
    # read with sharing that allows the loaded assembly.
    Add-Type -AssemblyName System.IO.Compression, System.IO.Compression.FileSystem
    $archive = [IO.Compression.ZipFile]::Open($script:PackagePath, [IO.Compression.ZipArchiveMode]::Create)
    try {
        foreach ($file in Get-ChildItem -LiteralPath $builtModule -Recurse -File) {
            $entryName = 'PSWinUtil/' + $file.FullName.Substring($builtModule.Length).TrimStart('\', '/').Replace('\', '/')
            $source = [IO.File]::Open($file.FullName, [IO.FileMode]::Open, [IO.FileAccess]::Read, [IO.FileShare]::ReadWrite -bor [IO.FileShare]::Delete)
            try {
                $destination = $archive.CreateEntry($entryName).Open()
                try {
                    $source.CopyTo($destination)
                } finally {
                    $destination.Dispose()
                }
            } finally {
                $source.Dispose()
            }
        }
    } finally {
        $archive.Dispose()
    }
    $script:ReleasesPath = Join-Path -Path $TestDrive -ChildPath 'releases.xml'
    Export-Clixml -LiteralPath $script:ReleasesPath -InputObject @(
        [pscustomobject]@{
            tag_name = "v$version"
            # Marked stable even for a preview build, so the README command, which installs a stable release, selects it.
            prerelease = $false
            draft = $false
            published_at = '2027-01-01T00:00:00Z'
            assets = @(
                [pscustomobject]@{
                    name = "PSWinUtil-$version.zip"
                    browser_download_url = "https://example.test/PSWinUtil-$version.zip"
                    digest = 'sha256:' + (Get-FileHash -LiteralPath $script:PackagePath -Algorithm SHA256).Hash.ToLowerInvariant()
                }
            )
        }
    )

    # Only GitHub is replaced. The downloaded package and the extracted files carry the mark of the web,
    # as a browser and File Explorer add it, so the test also shows that the installer removes the mark.
    $script:NetworkStub = @'
function Invoke-RestMethod {
    param([Parameter(Position = 0)][uri]$Uri, [hashtable]$Headers, [switch]$UseBasicParsing)
    if ($Uri.AbsolutePath -like '*/install.ps1') {
        return [IO.File]::ReadAllText('INSTALLER_PATH')
    }
    Import-Clixml -LiteralPath 'RELEASES_PATH'
}
function Invoke-WebRequest {
    param([uri]$Uri, [string]$OutFile, [hashtable]$Headers, [switch]$UseBasicParsing)
    Copy-Item -LiteralPath 'PACKAGE_PATH' -Destination $OutFile
    Set-Content -LiteralPath $OutFile -Stream Zone.Identifier -Value "[ZoneTransfer]`r`nZoneId=3"
}
function Expand-Archive {
    param([string]$LiteralPath, [string]$DestinationPath)
    Microsoft.PowerShell.Archive\Expand-Archive -LiteralPath $LiteralPath -DestinationPath $DestinationPath
    Get-ChildItem -LiteralPath $DestinationPath -Recurse -File | ForEach-Object {
        Set-Content -LiteralPath $_.FullName -Stream Zone.Identifier -Value "[ZoneTransfer]`r`nZoneId=3"
    }
}
'@.Replace('INSTALLER_PATH', $script:InstallerPath).Replace('RELEASES_PATH', $script:ReleasesPath).Replace('PACKAGE_PATH', $script:PackagePath)

    function Invoke-TestPowerShell {
        param(
            [Parameter(Mandatory = $true)]
            [string]$Command,

            [string]$ExecutionPolicy,

            [string]$ModulePath
        )

        $arguments = @('-NoProfile', '-NonInteractive')
        if ($ExecutionPolicy) {
            $arguments += @('-ExecutionPolicy', $ExecutionPolicy)
        }
        $prefix = ''
        if ($ModulePath) {
            $prefix = "`$env:PSModulePath = '$ModulePath;' + `$env:PSModulePath`n"
        }
        # Windows PowerShell 5.1 writes warnings from the installer's advanced script block to the console even when the
        # caller redirects the warning stream, so the test replaces Write-Warning with a function that prints the same line.
        $prefix += "function Write-Warning { param([string]`$Message) 'WARNING: ' + `$Message }`n"
        $encoded = [Convert]::ToBase64String([Text.Encoding]::Unicode.GetBytes($prefix + $Command))

        # The test runner's -ExecutionPolicy reaches child processes through this variable, which would hide the policy under test.
        $savedPreference = $env:PSExecutionPolicyPreference
        Remove-Item -Path Env:\PSExecutionPolicyPreference -ErrorAction SilentlyContinue
        # The child's error stream is part of what the user sees, so it is captured with the output instead of stopping the test.
        $savedErrorAction = $ErrorActionPreference
        $ErrorActionPreference = 'Continue'
        try {
            (& powershell.exe @arguments -EncodedCommand $encoded 2>&1 | Out-String)
        } finally {
            $ErrorActionPreference = $savedErrorAction
            if ($null -ne $savedPreference) {
                $env:PSExecutionPolicyPreference = $savedPreference
            }
        }
    }

    function Write-TestExecutionPolicy {
        param(
            [Parameter(Mandatory = $true)]
            [string]$Scope,

            [Parameter(Mandatory = $true)]
            [string]$Policy
        )

        try {
            Set-ExecutionPolicy -Scope $Scope -ExecutionPolicy $Policy -Force -ErrorAction Stop
        } catch {
            # The test runner's Process scope or Group Policy overrides the value, but the value is still saved.
            if ($_.FullyQualifiedErrorId -notlike 'ExecutionPolicyOverride*') {
                throw
            }
        }
    }

    $script:ImportCommand = @'
try {
    Import-Module -Name PSWinUtil -ErrorAction Stop
    'Imported PSWinUtil ' + (Get-Module -Name PSWinUtil).Version
} catch {
    'Import failed: ' + $_.Exception.Message
}
'@

    function Get-TestMarkedFile {
        param(
            [Parameter(Mandatory = $true)]
            [string]$Path
        )

        @(Get-ChildItem -LiteralPath $Path -Recurse -File | Where-Object {
                $null -ne (Get-Item -LiteralPath $_.FullName -Stream Zone.Identifier -ErrorAction SilentlyContinue)
            })
    }
}

Describe 'One-line installer under each execution policy of its window' {
    # The installer is text run by iex or a script block, so the policy does not stop it.
    # Importing the module runs its script files, so Restricted and AllSigned stop that.
    It 'installs PSWinUtil under <Policy>, and the module <Import>' -ForEach @(
        @{ Policy = 'Restricted'; Import = 'is blocked' }
        @{ Policy = 'AllSigned'; Import = 'is blocked' }
        @{ Policy = 'RemoteSigned'; Import = 'loads' }
        @{ Policy = 'Unrestricted'; Import = 'loads' }
        @{ Policy = 'Bypass'; Import = 'loads' }
    ) {
        $modulePath = Join-Path -Path $TestDrive -ChildPath $Policy
        $command = @(
            $script:NetworkStub
            "& ([scriptblock]::Create((irm https://raw.githubusercontent.com/yuusakuri/PSWinUtil/master/install.ps1))) -ModulePath '$modulePath' 3>`$null"
            $script:ImportCommand
        ) -join "`n"

        $output = Invoke-TestPowerShell -Command $command -ExecutionPolicy $Policy -ModulePath $modulePath

        $output | Should -BeLike '*PSWinUtil * was installed in *'
        $installedPath = Join-Path -Path $modulePath -ChildPath "PSWinUtil/$script:ModuleVersion"
        Join-Path -Path $installedPath -ChildPath 'PSWinUtil.psd1' | Should -Exist
        @(Get-TestMarkedFile -Path $installedPath) | Should -HaveCount 0
        if ($Import -eq 'loads') {
            $output | Should -BeLike "*Imported PSWinUtil $script:ModuleVersion*"
        } else {
            $output | Should -BeLike '*Import failed: *'
        }
    }
}

Describe 'README installation command under machine and user execution policies' {
    BeforeAll {
        $readme = [IO.File]::ReadAllText((Join-Path -Path $repositoryRoot -ChildPath 'README.md'))
        if ($readme -notmatch '(?s)### Execution policy.*?```powershell\r?\n(?<Code>.*?)```') {
            throw 'README.md has no execution policy commands.'
        }
        $policyCommand = $Matches['Code']
        if ($readme -notmatch '(?s)### One-line installer.*?```powershell\r?\n(?<Code>.*?)```') {
            throw 'README.md has no one-line installer command.'
        }
        # The commands are run as they are written in README.md, in the order that README.md gives them.
        $script:ReadmeCommand = $policyCommand + $Matches['Code']
        $script:UserModulePath = Join-Path -Path ([Environment]::GetFolderPath('MyDocuments')) -ChildPath 'WindowsPowerShell\Modules'
        $script:PolicyKey = 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\PowerShell'
    }

    BeforeEach {
        $script:SavedPolicy = @{
            CurrentUser = [string](Get-ExecutionPolicy -Scope CurrentUser)
            LocalMachine = [string](Get-ExecutionPolicy -Scope LocalMachine)
        }
        $script:PolicyKeyExisted = Test-Path -LiteralPath $script:PolicyKey
        $script:SavedPolicyValues = if ($script:PolicyKeyExisted) { Get-ItemProperty -LiteralPath $script:PolicyKey } else { $null }
        $script:InstalledModule = Join-Path -Path $script:UserModulePath -ChildPath 'PSWinUtil'
        $script:ModuleBackup = $null
        if (Test-Path -LiteralPath $script:InstalledModule) {
            $script:ModuleBackup = Join-Path -Path $TestDrive -ChildPath ('PSWinUtil-' + [guid]::NewGuid().ToString('N'))
            Move-Item -LiteralPath $script:InstalledModule -Destination $script:ModuleBackup
        }
    }

    AfterEach {
        if (-not $script:PolicyKeyExisted) {
            Remove-Item -LiteralPath $script:PolicyKey -Recurse -Force -ErrorAction SilentlyContinue
        } else {
            foreach ($name in @('EnableScripts', 'ExecutionPolicy')) {
                Remove-ItemProperty -LiteralPath $script:PolicyKey -Name $name -ErrorAction SilentlyContinue
                if ($null -ne $script:SavedPolicyValues.PSObject.Properties[$name]) {
                    New-ItemProperty -LiteralPath $script:PolicyKey -Name $name -Value $script:SavedPolicyValues.$name -Force | Out-Null
                }
            }
        }
        Write-TestExecutionPolicy -Scope CurrentUser -Policy Undefined
        Write-TestExecutionPolicy -Scope LocalMachine -Policy $script:SavedPolicy.LocalMachine
        Write-TestExecutionPolicy -Scope CurrentUser -Policy $script:SavedPolicy.CurrentUser
        Remove-Item -LiteralPath $script:InstalledModule -Recurse -Force -ErrorAction SilentlyContinue
        if ($script:ModuleBackup) {
            Move-Item -LiteralPath $script:ModuleBackup -Destination $script:InstalledModule
        }
    }

    It 'installs PSWinUtil and loads it in a new window when <Name>' -Skip:(-not $runPolicyIntegration) -ForEach @(
        @{ Name = 'a new client has Restricted for the machine'; LocalMachine = 'Restricted'; CurrentUser = 'Undefined'; GroupPolicy = $null; Loads = $true }
        @{ Name = 'the machine requires AllSigned'; LocalMachine = 'AllSigned'; CurrentUser = 'Undefined'; GroupPolicy = $null; Loads = $true }
        @{ Name = 'the user requires AllSigned'; LocalMachine = 'RemoteSigned'; CurrentUser = 'AllSigned'; GroupPolicy = $null; Loads = $true }
        @{ Name = 'the user has Restricted'; LocalMachine = 'RemoteSigned'; CurrentUser = 'Restricted'; GroupPolicy = $null; Loads = $true }
        @{ Name = 'the user has Bypass'; LocalMachine = 'Restricted'; CurrentUser = 'Bypass'; GroupPolicy = $null; Loads = $true }
        @{ Name = 'no policy is set'; LocalMachine = 'Undefined'; CurrentUser = 'Undefined'; GroupPolicy = $null; Loads = $true }
        @{ Name = 'Group Policy allows RemoteSigned over a Restricted user policy'; LocalMachine = 'Restricted'; CurrentUser = 'Restricted'; GroupPolicy = 'RemoteSigned'; Loads = $true }
        @{ Name = 'Group Policy requires AllSigned'; LocalMachine = 'RemoteSigned'; CurrentUser = 'Undefined'; GroupPolicy = 'AllSigned'; Loads = $false }
    ) {
        Write-TestExecutionPolicy -Scope CurrentUser -Policy Undefined
        Write-TestExecutionPolicy -Scope LocalMachine -Policy $LocalMachine
        Write-TestExecutionPolicy -Scope CurrentUser -Policy $CurrentUser
        Get-ExecutionPolicy -Scope LocalMachine | Should -Be $LocalMachine
        Get-ExecutionPolicy -Scope CurrentUser | Should -Be $CurrentUser
        if ($GroupPolicy) {
            New-Item -Path $script:PolicyKey -Force | Out-Null
            New-ItemProperty -LiteralPath $script:PolicyKey -Name EnableScripts -PropertyType DWord -Value 1 -Force | Out-Null
            New-ItemProperty -LiteralPath $script:PolicyKey -Name ExecutionPolicy -PropertyType String -Value $GroupPolicy -Force | Out-Null
        }

        $installOutput = Invoke-TestPowerShell -Command ($script:NetworkStub + "`n" + $script:ReadmeCommand)
        $importOutput = Invoke-TestPowerShell -Command $script:ImportCommand

        $installOutput | Should -BeLike '*PSWinUtil * was installed in *'
        @(Get-TestMarkedFile -Path $script:InstalledModule) | Should -HaveCount 0
        if ($Loads) {
            $importOutput | Should -BeLike "*Imported PSWinUtil $script:ModuleVersion*"
        } else {
            # Group Policy cannot be changed by the user, so the installer says whom to ask.
            $installOutput | Should -BeLike "*Group Policy sets the execution policy to $GroupPolicy*administrator*"
            $importOutput | Should -BeLike '*Import failed: *'
        }
    }
}
