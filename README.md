# PSWinUtil

English | [日本語](README.ja.md)

PSWinUtil provides Windows PowerShell 5.1 commands for configuring Windows settings and development tools from scripts.

It provides commands to:

- Configure Windows interface, security, sign-in, and notification settings.
- Manage environment variables, `PATH` entries, registry properties, startup entries, keyboard remapping, and automatic sign-in.
- Work with UTF-8 text files, paths, URIs, SSH keys, downloads, and development tools.
- Repair and format USB disks, and write ISO images to them as UEFI boot media.

## Install

### Requirements

- Windows.
- Windows PowerShell 5.1 with the `Desktop` edition.

### Execution policy

PSWinUtil is not signed, so the execution policy must allow unsigned local scripts before PowerShell can load it. This applies to every installation method below. Run these two commands in Windows PowerShell first:

```powershell
Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass -Force
Set-ExecutionPolicy -Scope CurrentUser -ExecutionPolicy RemoteSigned -Force
```

- The first command applies `Bypass` to the current window only. It is not saved, and it ends when you close the window.
- The second command applies `RemoteSigned` to the current user and is saved, so PSWinUtil also loads in new windows. Without it, PSWinUtil loads only in the window where you ran the first command.

`Set-ExecutionPolicy` accepts one scope per call, so each scope needs its own command. If Group Policy sets the execution policy, neither command can override it.

### One-line installer

Run this command in Windows PowerShell to install the latest stable release for the current user:

```powershell
irm https://raw.githubusercontent.com/yuusakuri/PSWinUtil/master/install.ps1 | iex
```

Run the same command again to update PSWinUtil. The installer downloads the module package attached to a [GitHub release](https://github.com/yuusakuri/PSWinUtil/releases), checks its SHA-256 digest and module manifest, and installs it in `Documents\WindowsPowerShell\Modules`.

To install the latest preview, or a specific version such as `2.0.0`, pass parameters to the installer:

```powershell
& ([scriptblock]::Create((irm https://raw.githubusercontent.com/yuusakuri/PSWinUtil/master/install.ps1))) -Prerelease
```

```powershell
& ([scriptblock]::Create((irm https://raw.githubusercontent.com/yuusakuri/PSWinUtil/master/install.ps1))) -Version 2.0.0
```

The installer runs under any execution policy, because `irm` passes it to PowerShell as text rather than as a script file. Loading the module afterwards runs its script files, which `Restricted` and `AllSigned` block. `RemoteSigned` still blocks unsigned files that are marked as downloaded from the internet, so the installer unblocks the files it installs. If Group Policy sets the execution policy, the installer shows a warning when the policy prevents loading PSWinUtil.

### PowerShell Gallery

Install PSWinUtil for the current user:

```powershell
Install-Module -Name 'Microsoft.PowerShell.PSResourceGet' -Scope CurrentUser
Import-Module -Name 'Microsoft.PowerShell.PSResourceGet'
Set-PSResourceRepository -Name 'PSGallery' -Trusted
Install-PSResource -Name 'PSWinUtil' -Scope CurrentUser -Repository PSGallery
```

Install the latest preview release for the current user:

```powershell
Install-PSResource -Name 'PSWinUtil' -Scope CurrentUser -Repository PSGallery -Prerelease
```

### Release ZIP

Download a ZIP from [Releases](https://github.com/yuusakuri/PSWinUtil/releases), unblock it with `Unblock-File`, extract it, and import the included `PSWinUtil.psd1` by its full path. Without `Unblock-File`, the `RemoteSigned` execution policy blocks the extracted files, because the browser marks the ZIP as downloaded from the internet and extracting it in File Explorer carries the mark to its files.

## Usage

Import the installed module and list its commands:

```powershell
Import-Module -Name 'PSWinUtil'
Get-Command -Module 'PSWinUtil'
```

Read an environment variable from the current user profile:

```powershell
Get-WUEnvironmentVariable -Name 'JAVA_HOME' -Scope User
```

Preview a persistent environment variable update:

```powershell
Set-WUEnvironmentVariable -Name 'MY_TOOL_HOME' -Value 'C:\Tools' -Scope User -WhatIf
```

Use `Get-Help` for a command's complete parameters, behavior, and examples. The help is in English or Japanese, according to the PowerShell UI culture:

```powershell
Get-Help -Name 'Set-WUEnvironmentVariable' -Full
```

## Documentation

- [Command reference](docs/reference/commands.md) lists the exported commands and links to the help of each command.
- [Why Android SDK tools need version care](docs/explanation/android-sdk.md) explains Android CLI, Command-Line Tools, and Flutter version considerations.
- [How PSWinUtil separates source, distribution, and tests](docs/explanation/architecture.md) explains the source, build, distribution, and test boundaries.
- [Test plan](docs/reference/test-plan.md) and [test model specification](docs/reference/test-model.md) define what the tests cover and why.
- [Releasing](RELEASING.md) describes version preparation and publication.
- [Changelog](CHANGELOG.md) records released and unreleased changes.

## Contributing

See [Contributing](CONTRIBUTING.md) for the development workflow, documentation rules, and verification.

## License

PSWinUtil is licensed under the [Apache License 2.0](LICENSE).
