# Changelog

Release history for PSWinUtil, organized by version.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/), and this project follows [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

### Added

- `Install-WUWingetPackage` accepts `-Source`, `-Scope`, and `-Override`.
- `install.ps1` installs or updates PSWinUtil for the current user from GitHub Releases with one command.
- `Repair-WUUsbDisk` brings offline or read-only USB disks online and assigns missing drive letters.
- `Format-WUUsbDisk` erases a USB disk and formats it as one volume.
- `New-WUBootableUsbDisk` writes an ISO image to a USB disk to create UEFI boot media.
- `Get-WUAndroidEmulator` lists local Android virtual device names.
- `Get-WUAndroidEmulatorPort` and `Test-WUAndroidEmulatorPort` find and test available emulator console ports.
- `Install-WUAndroidSdk` uses Android CLI to install missing stable Android SDK packages and configures the SDK environment.
- `Invoke-WUHttpFileDownload` downloads files directly and resumes interrupted transfers from saved content.
- `Enable-WUCommandOverride` and `Disable-WUCommandOverride` control content command overrides.
- `Set-WUProgressPreference` controls progress display for the current session.
- `Install-WUGit` installs Git for Windows and configures its path.
- `Install-WUNotoSerifJp` installs the Japanese serif (Mincho) font Noto Serif JP, and `Install-WUMonaspace` installs the five Monaspace variable fonts, for the current user.
- `Confirm-WUAction` asks a Yes or No question with the host's choice prompt; the default answer is No unless `-Default Yes` is given.
- `dev.ps1 bump` and `dev.ps1 release` prepare and publish releases.
- Preview versions publish to PowerShell Gallery and GitHub Releases without replacing the corresponding stable release.
- Command help in English and Japanese. `Get-Help` shows the help for the PowerShell UI culture, and English for any other culture. The help sources are in `docs/reference/commands/`.
- `dev.ps1 docs` refreshes the command help sources and generates the English and Japanese command references and test case specifications; `docs check` verifies them.
- A ModuleBuilder-based build, PSScriptAnalyzer checks, unit and integration tests, and tidy checks for Windows PowerShell 5.1.
- Commands for environment variables, registry settings, startup entries, automatic logon, keyboard remapping, Windows 11 settings, certificate trust, downloads, package installation, and Android and Flutter tooling.
- A compiled `PSWinUtil.Native` assembly for Windows native interoperability.

### Changed

- `Install-WUMicrosoftOffice` installs Microsoft 365 Apps from WinGet when no configuration file is given.
- `Install-WUGitCredentialManager` installs the WinGet package instead of downloading the installer from GitHub.
- `Install-WUChatGpt`, `Install-WULine`, `Install-WUVisualStudioBuildTools`, and `Install-WUVisualStudioCommunity` install through `Install-WUWingetPackage`, so a missing Windows Package Manager is reported by name.
- `Install-WUNotoSansJp` uses the shared user font installer, so it also loads the font into the current Windows session and notifies running apps. User font installers unload a loaded font before replacing its file.
- `dev.ps1 setup` installs the pinned development modules, which `install.ps1` installed before.
- Direct HTTP SDK downloads use progress-based resume without retry-count or timeout parameters.
- `Start-WUAndroidEmulator` assigns ports, starts the selected virtual devices, and waits for ADB availability. `-Name` selects one device, `-Port` sets its console port, `-TimeoutSeconds` limits the wait, and `-NoWait` returns after launch.
- Rebuilt the module around one public or private function per source file and a generated distribution under `output/PSWinUtil`.
- Limited the supported runtime to Windows PowerShell 5.1 Desktop.
- Removed third-party module and executable installation from module import.
- Standardized public command help, error handling, pipeline behavior, and `ShouldProcess` support.

### Fixed

- `Clear-WUDirectory` removes read-only files instead of failing on them.
- `Import-WUCertificateAuthority` reports a file that is not a certificate as an invalid certificate instead of failing with an internal error.
- `Invoke-WUGitCredentialsRemove` and `Connect-WUDockerArtifactory` work when Git for Windows puts more than one `git.exe` on `PATH`, and pass standard input without a UTF-8 byte order mark, which Git and Docker read as part of the first line.
- `Disable-WUWindowsAutoLogon` no longer fails when auto logon has no stored password.
- `Enable-WUWindowsAutoLogon` and `Disable-WUWindowsAutoLogon` remove a plain-text `DefaultPassword` registry value, so the password is kept only as the encrypted LSA secret.
- `Get-WUAndroidDeviceScreenshot` and the 7-Zip lookup use the first matching executable when several are on `PATH`.

### Removed

- The legacy source layout and obsolete public commands from the 1.x module.

## 1.3.0 - 1.6.9

The 1.x releases between 1.2.2 and 1.6.9 are listed with their notes and tags in [Releases](https://github.com/yuusakuri/PSWinUtil/releases).

## [1.2.2]

- `Add-WUEnvPath`: Fixed this script not being able to run.
- Added description to manifest.

## [1.2.0]

- `Disable-WUWindowsSecurityNonCriticalNotifications`: Added to disable non-essential notifications for Windows Security.
- `Enable-WUWindowsSecurityNonCriticalNotifications`: Added to enable non-essential notifications for Windows Security

## [1.1.0]

- `Set-WUPS1Action`: Modify parameter set.
- `Set-WUWindowsAutoLogin`: Added to set automatic login for windows.
- `Set-WUScalingBehavior`: Added to set high DPI scaling per app.

## [1.0.0]

- Initial stable release

[Unreleased]: https://github.com/yuusakuri/PSWinUtil/compare/v1.6.9...HEAD
[1.2.2]: https://github.com/yuusakuri/PSWinUtil/commit/8e3bde8
[1.2.0]: https://github.com/yuusakuri/PSWinUtil/releases/tag/v1.2.0
[1.1.0]: https://github.com/yuusakuri/PSWinUtil/commit/d505e3e
[1.0.0]: https://github.com/yuusakuri/PSWinUtil/releases/tag/v1.0.0
