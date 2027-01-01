# PSWinUtil

English | [日本語](README.ja.md)

PSWinUtil provides Windows PowerShell 5.1 commands for configuring Windows settings and development tools from scripts.

It provides commands to:

- Configure Windows interface settings.
- Configure Windows security settings.
- Configure sign-in settings.
- Configure notification settings.
- Manage environment variables.
- Manage `PATH` entries.
- Manage registry properties.
- Manage startup entries.
- Remap keys.
- Manage automatic sign-in.
- Work with UTF-8 text files.
- Resolve paths.
- Build URIs.
- Manage SSH keys.
- Download files.
- Install development tools.
- Repair USB disks.
- Format USB disks.
- Create UEFI boot media from ISO images.

## Install

### Execution policy

PSWinUtil is not signed, so the execution policy must allow unsigned local scripts before PowerShell can load it. Run this command in Windows PowerShell first:

```powershell
Set-ExecutionPolicy -Scope CurrentUser -ExecutionPolicy RemoteSigned -Force
```

The command sets the execution policy of the current user to `RemoteSigned` and saves it. However, if Group Policy sets the execution policy, the command cannot override it.

### Installer

Run this command in Windows PowerShell to install the latest stable release for the current user:

```powershell
irm https://raw.githubusercontent.com/yuusakuri/PSWinUtil/master/install.ps1 | iex
```

Run the same command again to update PSWinUtil. PSWinUtil is installed in `Documents\WindowsPowerShell\Modules`.

Install the latest preview release:

```powershell
& ([scriptblock]::Create((irm https://raw.githubusercontent.com/yuusakuri/PSWinUtil/master/install.ps1))) -Prerelease
```

Install a specific version such as `2.0.0`:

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

Download a ZIP from [Releases](https://github.com/yuusakuri/PSWinUtil/releases), unblock it with `Unblock-File`, extract it, and import the included `PSWinUtil.psd1` by its full path.

## Usage

List the commands of PSWinUtil:

```powershell
Get-Command -Module 'PSWinUtil'
```

For example, this command adds `C:\Tools` to the end of the current user's PATH:

```powershell
Add-WUPathEnvironmentVariable -Path 'C:\Tools' -Scope User
```

`Get-Help` shows the full help of a command in English or Japanese:

```powershell
Get-Help -Name 'Add-WUPathEnvironmentVariable' -Full
```

## Documentation

- [Command reference](docs/reference/commands.md)
- [Why Android SDK tools need version care](docs/explanation/android-sdk.md)
- [How PSWinUtil separates source, distribution, and tests](docs/explanation/architecture.md)
- [Test plan](docs/reference/test-plan.md) and [test model specification](docs/reference/test-model.md)
- [Releasing](RELEASING.md)
- [Changelog](CHANGELOG.md)

## Contributing

To take part in the development of PSWinUtil, see [Contributing](CONTRIBUTING.md).

## License

PSWinUtil is licensed under the [Apache License 2.0](LICENSE).
