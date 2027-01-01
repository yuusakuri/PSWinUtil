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

- Windows PowerShell 5.1.

### Execution policy

PSWinUtil is not signed, so the execution policy must allow unsigned local scripts before PowerShell can load it. This applies to every installation method below. Run this command in Windows PowerShell first:

```powershell
Set-ExecutionPolicy -Scope CurrentUser -ExecutionPolicy RemoteSigned -Force
```

The command applies `RemoteSigned` to the current user and saves it, so it takes effect in the current window and in new windows. If Group Policy sets the execution policy, the command cannot override it.

### One-line installer

Run this command in Windows PowerShell to install the latest stable release for the current user:

```powershell
irm https://raw.githubusercontent.com/yuusakuri/PSWinUtil/master/install.ps1 | iex
```

Run the same command again to update PSWinUtil. PSWinUtil is installed in `Documents\WindowsPowerShell\Modules`.

To install the latest preview, or a specific version such as `2.0.0`, pass parameters to the installer:

```powershell
& ([scriptblock]::Create((irm https://raw.githubusercontent.com/yuusakuri/PSWinUtil/master/install.ps1))) -Prerelease
```

```powershell
& ([scriptblock]::Create((irm https://raw.githubusercontent.com/yuusakuri/PSWinUtil/master/install.ps1))) -Version 2.0.0
```

### PowerShell Gallery

Install PSWinUtil for the current user:

```powershell
Install-Module -Name 'Microsoft.PowerShell.PSResourceGet' -Scope CurrentUser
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

List the commands of PSWinUtil. PowerShell imports the module automatically when you use it:

```powershell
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

- [Command reference](docs/reference/commands.md)
- [Why Android SDK tools need version care](docs/explanation/android-sdk.md)
- [How PSWinUtil separates source, distribution, and tests](docs/explanation/architecture.md)
- [Test plan](docs/reference/test-plan.md) and [test model specification](docs/reference/test-model.md)
- [Releasing](RELEASING.md)
- [Changelog](CHANGELOG.md)

## Contributing

See [Contributing](CONTRIBUTING.md) for the development workflow, documentation rules, and verification.

## License

PSWinUtil is licensed under the [Apache License 2.0](LICENSE).
