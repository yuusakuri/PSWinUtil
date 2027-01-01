# Command reference

English | [日本語](commands.ja.md)

The following table lists the exported commands. Each command name links to its help. `Get-Help` shows the same help in English or Japanese, according to the PowerShell UI culture, and in English for any other culture.

| Command | Synopsis |
| --- | --- |
| [`Add-Content`](commands/Add-Content.md) | Appends content with UTF-8 without BOM and LF by default. |
| [`Add-WUPathEnvironmentVariable`](commands/Add-WUPathEnvironmentVariable.md) | Adds paths to the PATH environment variable. |
| [`Add-WUSshKey`](commands/Add-WUSshKey.md) | Adds an existing private key to the SSH agent. |
| [`Assert-WUCommand`](commands/Assert-WUCommand.md) | Throws when a named command is unavailable on PATH. |
| [`Assert-WUPSScript`](commands/Assert-WUPSScript.md) | Throws when a PowerShell script has syntax errors. |
| [`Assert-WUPathProperty`](commands/Assert-WUPathProperty.md) | Validates resolved PowerShell paths against existence and item type requirements. |
| [`Clear-WUAndroidLog`](commands/Clear-WUAndroidLog.md) | Clears the log buffers on an Android device. |
| [`Clear-WUDirectory`](commands/Clear-WUDirectory.md) | Removes the contents of a directory. |
| [`Compare-WUDirectory`](commands/Compare-WUDirectory.md) | Compares relative file paths and content in two directories. |
| [`Compare-WUPath`](commands/Compare-WUPath.md) | Compares two PATH environment variable items. |
| [`Confirm-WUAction`](commands/Confirm-WUAction.md) | Prompts for a yes-or-no decision and returns whether the answer is yes. |
| [`Connect-WUDockerArtifactory`](commands/Connect-WUDockerArtifactory.md) | Signs in to an Artifactory Docker registry with an access token. |
| [`Convert-WUUri`](commands/Convert-WUUri.md) | Converts a URI by removing selected components. |
| [`ConvertTo-WUCmdArgument`](commands/ConvertTo-WUCmdArgument.md) | Quotes supported argument values for a Windows batch command. |
| [`ConvertTo-WUCommandLineArgument`](commands/ConvertTo-WUCommandLineArgument.md) | Quotes an argument for a Windows executable command line. |
| [`ConvertTo-WUFullPath`](commands/ConvertTo-WUFullPath.md) | Converts file system paths to fully qualified paths. |
| [`ConvertTo-WUNativeCommandArgument`](commands/ConvertTo-WUNativeCommandArgument.md) | Converts values for native command arguments. |
| [`ConvertTo-WUPSStringLiteral`](commands/ConvertTo-WUPSStringLiteral.md) | Converts strings to PowerShell string literals. |
| [`Copy-WUAndroidFileFromDevice`](commands/Copy-WUAndroidFileFromDevice.md) | Copies files from an Android device. |
| [`Copy-WUAndroidFileToDevice`](commands/Copy-WUAndroidFileToDevice.md) | Copies files to an Android device. |
| [`Copy-WUDockerFileFromContainer`](commands/Copy-WUDockerFileFromContainer.md) | Copies a file from a Docker container. |
| [`Copy-WUDockerFileToContainer`](commands/Copy-WUDockerFileToContainer.md) | Copies a file to a Docker container. |
| [`Disable-WUAppLaunchTracking`](commands/Disable-WUAppLaunchTracking.md) | Disables application launch tracking. |
| [`Disable-WUAppSuggestions`](commands/Disable-WUAppSuggestions.md) | Disables application suggestions. |
| [`Disable-WUAutomaticLock`](commands/Disable-WUAutomaticLock.md) | Disables automatic locking after a period of user inactivity. |
| [`Disable-WUAutomaticUpdate`](commands/Disable-WUAutomaticUpdate.md) | Configures Windows Update to notify before downloading. |
| [`Disable-WUClassicContextMenu`](commands/Disable-WUClassicContextMenu.md) | Disables the classic Windows 11 Explorer context menu. |
| [`Disable-WUCommandOverride`](commands/Disable-WUCommandOverride.md) | Disables command overrides. |
| [`Disable-WUDarkMode`](commands/Disable-WUDarkMode.md) | Disables dark mode. |
| [`Disable-WUDeviceSetupSuggestions`](commands/Disable-WUDeviceSetupSuggestions.md) | Disables device setup suggestions. |
| [`Disable-WUEdgeFirstRunExperience`](commands/Disable-WUEdgeFirstRunExperience.md) | Disables the Microsoft Edge first-run experience. |
| [`Disable-WUFileHistory`](commands/Disable-WUFileHistory.md) | Disables File History. |
| [`Disable-WULockScreen`](commands/Disable-WULockScreen.md) | Disables the lock screen. |
| [`Disable-WULockWorkstation`](commands/Disable-WULockWorkstation.md) | Disables workstation locking. |
| [`Disable-WULongPaths`](commands/Disable-WULongPaths.md) | Disables long Windows paths. |
| [`Disable-WURequireSignInOnWakeup`](commands/Disable-WURequireSignInOnWakeup.md) | Disables sign-in after wakeup. |
| [`Disable-WUSaveZoneInformation`](commands/Disable-WUSaveZoneInformation.md) | Disables download zone information. |
| [`Disable-WUSleep`](commands/Disable-WUSleep.md) | Disables automatic sleep for the selected power sources. |
| [`Disable-WUSmartScreenInShell`](commands/Disable-WUSmartScreenInShell.md) | Disables SmartScreen in the Windows shell. |
| [`Disable-WUUac`](commands/Disable-WUUac.md) | Disables User Account Control. |
| [`Disable-WUWebsiteAccessToLanguageList`](commands/Disable-WUWebsiteAccessToLanguageList.md) | Disables website access to the language list. |
| [`Disable-WUWidgets`](commands/Disable-WUWidgets.md) | Disables Windows widgets. |
| [`Disable-WUWindowsAutoLogon`](commands/Disable-WUWindowsAutoLogon.md) | Disables Windows auto logon. |
| [`Disable-WUWindowsHelloForBusiness`](commands/Disable-WUWindowsHelloForBusiness.md) | Disables Windows Hello for Business. |
| [`Disable-WUWindowsMediaPlayerFirstUseDialogBoxes`](commands/Disable-WUWindowsMediaPlayerFirstUseDialogBoxes.md) | Disables Windows Media Player first-use dialog boxes. |
| [`Disable-WUWindowsSecurityAllNotifications`](commands/Disable-WUWindowsSecurityAllNotifications.md) | Disables all Windows Security notifications. |
| [`Disable-WUWindowsSecurityNonCriticalNotifications`](commands/Disable-WUWindowsSecurityNonCriticalNotifications.md) | Disables non-critical Windows Security notifications. |
| [`Edit-WUSshKey`](commands/Edit-WUSshKey.md) | Changes an SSH key passphrase or comment. |
| [`Enable-WUAppLaunchTracking`](commands/Enable-WUAppLaunchTracking.md) | Enables application launch tracking. |
| [`Enable-WUAppSuggestions`](commands/Enable-WUAppSuggestions.md) | Enables application suggestions. |
| [`Enable-WUAutomaticLock`](commands/Enable-WUAutomaticLock.md) | Enables automatic locking after a period of user inactivity. |
| [`Enable-WUAutomaticUpdate`](commands/Enable-WUAutomaticUpdate.md) | Enables scheduled Windows Update installation. |
| [`Enable-WUClassicContextMenu`](commands/Enable-WUClassicContextMenu.md) | Enables the classic Windows 11 Explorer context menu. |
| [`Enable-WUCommandOverride`](commands/Enable-WUCommandOverride.md) | Enables command overrides. |
| [`Enable-WUDarkMode`](commands/Enable-WUDarkMode.md) | Enables dark mode. |
| [`Enable-WUDeviceSetupSuggestions`](commands/Enable-WUDeviceSetupSuggestions.md) | Enables device setup suggestions. |
| [`Enable-WUEdgeFirstRunExperience`](commands/Enable-WUEdgeFirstRunExperience.md) | Enables the Microsoft Edge first-run experience. |
| [`Enable-WUFileHistory`](commands/Enable-WUFileHistory.md) | Enables File History. |
| [`Enable-WUGoogleJapaneseInput`](commands/Enable-WUGoogleJapaneseInput.md) | Adds Google Japanese Input for the current user. |
| [`Enable-WULockScreen`](commands/Enable-WULockScreen.md) | Enables the lock screen. |
| [`Enable-WULockWorkstation`](commands/Enable-WULockWorkstation.md) | Enables workstation locking. |
| [`Enable-WULongPaths`](commands/Enable-WULongPaths.md) | Enables long Windows paths. |
| [`Enable-WUNodeCorepack`](commands/Enable-WUNodeCorepack.md) | Enables Corepack package manager shims for Node.js. |
| [`Enable-WURequireSignInOnWakeup`](commands/Enable-WURequireSignInOnWakeup.md) | Enables sign-in after wakeup. |
| [`Enable-WUSaveZoneInformation`](commands/Enable-WUSaveZoneInformation.md) | Enables download zone information. |
| [`Enable-WUSleep`](commands/Enable-WUSleep.md) | Enables automatic sleep for the selected power sources. |
| [`Enable-WUSmartScreenInShell`](commands/Enable-WUSmartScreenInShell.md) | Enables SmartScreen in the Windows shell. |
| [`Enable-WUSshAutoAddKey`](commands/Enable-WUSshAutoAddKey.md) | Configures OpenSSH to add an authentication key to the running agent on use. |
| [`Enable-WUUac`](commands/Enable-WUUac.md) | Enables User Account Control. |
| [`Enable-WUWebsiteAccessToLanguageList`](commands/Enable-WUWebsiteAccessToLanguageList.md) | Enables website access to the language list. |
| [`Enable-WUWidgets`](commands/Enable-WUWidgets.md) | Enables Windows widgets. |
| [`Enable-WUWindowsAutoLogon`](commands/Enable-WUWindowsAutoLogon.md) | Enables Windows auto logon. |
| [`Enable-WUWindowsHelloForBusiness`](commands/Enable-WUWindowsHelloForBusiness.md) | Enables Windows Hello for Business. |
| [`Enable-WUWindowsMediaPlayerFirstUseDialogBoxes`](commands/Enable-WUWindowsMediaPlayerFirstUseDialogBoxes.md) | Enables Windows Media Player first-use dialog boxes. |
| [`Enable-WUWindowsSecurityAllNotifications`](commands/Enable-WUWindowsSecurityAllNotifications.md) | Enables all Windows Security notifications. |
| [`Enable-WUWindowsSecurityNonCriticalNotifications`](commands/Enable-WUWindowsSecurityNonCriticalNotifications.md) | Enables non-critical Windows Security notifications. |
| [`Enter-WUDockerContainer`](commands/Enter-WUDockerContainer.md) | Runs an interactive command in a Docker container. |
| [`Expand-WUArchive`](commands/Expand-WUArchive.md) | Extracts an archive or selected entries from it. |
| [`Export-WUChromeBookmark`](commands/Export-WUChromeBookmark.md) | Exports Chrome bookmarks from a profile directory. |
| [`Export-WUChromePreference`](commands/Export-WUChromePreference.md) | Exports Chrome preferences from a profile directory. |
| [`Export-WUChromeUserData`](commands/Export-WUChromeUserData.md) | Exports bookmarks and preferences for matching Chrome profiles. |
| [`Find-WUChromeProfile`](commands/Find-WUChromeProfile.md) | Finds Chrome profiles whose recorded email address matches. |
| [`Format-WUUsbDisk`](commands/Format-WUUsbDisk.md) | Erases a USB disk and formats it as one volume. |
| [`Get-Content`](commands/Get-Content.md) | Gets content with UTF-8 as the default file encoding. |
| [`Get-SystemArchitecture`](commands/Get-SystemArchitecture.md) | Gets the Windows system architecture. |
| [`Get-WUAndroidBuildToolVersion`](commands/Get-WUAndroidBuildToolVersion.md) | Lists stable Android SDK Build Tools versions. |
| [`Get-WUAndroidDevice`](commands/Get-WUAndroidDevice.md) | Gets Android hardware profile IDs that can be used to create virtual devices. |
| [`Get-WUAndroidDeviceScreenshot`](commands/Get-WUAndroidDeviceScreenshot.md) | Saves a PNG screenshot from an Android device. |
| [`Get-WUAndroidEmulator`](commands/Get-WUAndroidEmulator.md) | Lists Android virtual device names that the emulator can start. |
| [`Get-WUAndroidEmulatorPort`](commands/Get-WUAndroidEmulatorPort.md) | Gets available Android emulator console ports. |
| [`Get-WUAndroidLog`](commands/Get-WUAndroidLog.md) | Reads the log buffers on an Android device. |
| [`Get-WUAndroidSdkDirectory`](commands/Get-WUAndroidSdkDirectory.md) | Gets the directory used by the Android SDK. |
| [`Get-WUAndroidSdkPlatformVersion`](commands/Get-WUAndroidSdkPlatformVersion.md) | Lists stable Android SDK Platform versions. |
| [`Get-WUAndroidSystemImage`](commands/Get-WUAndroidSystemImage.md) | Gets available Android system image packages. |
| [`Get-WUChromeProfileEmail`](commands/Get-WUChromeProfileEmail.md) | Gets the recorded email address from a Chrome profile. |
| [`Get-WUDockerContainer`](commands/Get-WUDockerContainer.md) | Lists containers in the active Docker context. |
| [`Get-WUEnvironmentVariable`](commands/Get-WUEnvironmentVariable.md) | Reads environment variable values from Process, User, or Machine scope. |
| [`Get-WUFileTreeWithContent`](commands/Get-WUFileTreeWithContent.md) | Lists a file tree and reads UTF-8 text content for each file. |
| [`Get-WUFlutterSdkUrl`](commands/Get-WUFlutterSdkUrl.md) | Gets a Flutter SDK download URL for Windows. |
| [`Get-WUFlutterSdkVersion`](commands/Get-WUFlutterSdkVersion.md) | Lists versions of Flutter SDK for Windows. |
| [`Get-WUGoVersion`](commands/Get-WUGoVersion.md) | Lists installable versions of Go. |
| [`Get-WUHostName`](commands/Get-WUHostName.md) | Gets the Windows computer name. |
| [`Get-WUJdkVersion`](commands/Get-WUJdkVersion.md) | Lists installable versions of Eclipse Temurin JDK. |
| [`Get-WUJfrogConfig`](commands/Get-WUJfrogConfig.md) | Gets connection profiles from JFrog CLI. |
| [`Get-WUKeyboardRemapping`](commands/Get-WUKeyboardRemapping.md) | Reads configured Windows keyboard scan code remappings. |
| [`Get-WUMicrosoftAccount`](commands/Get-WUMicrosoftAccount.md) | Lists Microsoft account identities registered in Windows. |
| [`Get-WUNodeJsVersion`](commands/Get-WUNodeJsVersion.md) | Lists installable versions of Node.js LTS. |
| [`Get-WUPublicIPAddress`](commands/Get-WUPublicIPAddress.md) | Gets the public IP address seen by the selected internet endpoint. |
| [`Get-WURegistryProperty`](commands/Get-WURegistryProperty.md) | Reads a named registry value and its registry data type. |
| [`Get-WURegistrySetting`](commands/Get-WURegistrySetting.md) | Gets a Windows registry setting state. |
| [`Get-WURubyVersion`](commands/Get-WURubyVersion.md) | Lists installable versions of RubyInstaller with Devkit. |
| [`Get-WURustVersion`](commands/Get-WURustVersion.md) | Lists stable versions of the Rust compiler. |
| [`Get-WUSshPrivateKeyFile`](commands/Get-WUSshPrivateKeyFile.md) | Lists files with a supported private SSH key header. |
| [`Get-WUStartupEntry`](commands/Get-WUStartupEntry.md) | Gets Windows startup entries. |
| [`Get-WUUnusedPort`](commands/Get-WUUnusedPort.md) | Gets a locally available TCP port. |
| [`Get-WUUsbDevice`](commands/Get-WUUsbDevice.md) | Lists USB storage disks. |
| [`Get-WUVisualStudioCodeExtension`](commands/Get-WUVisualStudioCodeExtension.md) | Lists installed Visual Studio Code extensions. |
| [`Get-WUWindowsAutoLogon`](commands/Get-WUWindowsAutoLogon.md) | Reads the Windows automatic logon configuration. |
| [`Import-WUCertificateAuthority`](commands/Import-WUCertificateAuthority.md) | Imports a public CA certificate into a Windows trusted root store. |
| [`Import-WUDotEnv`](commands/Import-WUDotEnv.md) | Loads dotenv assignments into the current PowerShell process. |
| [`Install-WU7Zip`](commands/Install-WU7Zip.md) | Installs 7-Zip with Windows Package Manager. |
| [`Install-WU7ZipPowerShellModule`](commands/Install-WU7ZipPowerShellModule.md) | Installs 7Zip4Powershell from PowerShell Gallery. |
| [`Install-WUAdobeAcrobatReader`](commands/Install-WUAdobeAcrobatReader.md) | Installs Adobe Acrobat Reader with Windows Package Manager. |
| [`Install-WUAltImeAhk`](commands/Install-WUAltImeAhk.md) | Installs alt-ime-ahk and configures it to start after signing in. |
| [`Install-WUAndroidBuildTool`](commands/Install-WUAndroidBuildTool.md) | Installs an Android SDK Build Tools package. |
| [`Install-WUAndroidCli`](commands/Install-WUAndroidCli.md) | Installs the Android CLI on Windows. |
| [`Install-WUAndroidCommandLineTool`](commands/Install-WUAndroidCommandLineTool.md) | Installs the Android SDK Command-Line Tools package. |
| [`Install-WUAndroidEmulator`](commands/Install-WUAndroidEmulator.md) | Installs the Android Emulator package when it is missing or a version is requested. |
| [`Install-WUAndroidPlatformTool`](commands/Install-WUAndroidPlatformTool.md) | Installs the Android Platform Tools package when it is missing or a version is requested. |
| [`Install-WUAndroidSdk`](commands/Install-WUAndroidSdk.md) | Installs Android CLI, SDK Platform, Build Tools, Platform Tools, Emulator, and Command-Line Tools. |
| [`Install-WUAndroidSdkPlatform`](commands/Install-WUAndroidSdkPlatform.md) | Installs an Android SDK Platform package for an API level. |
| [`Install-WUAndroidStudio`](commands/Install-WUAndroidStudio.md) | Installs Android Studio with Windows Package Manager. |
| [`Install-WUAntigravity`](commands/Install-WUAntigravity.md) | Installs Antigravity with Windows Package Manager. |
| [`Install-WUAntigravityIde`](commands/Install-WUAntigravityIde.md) | Installs Antigravity Ide with Windows Package Manager. |
| [`Install-WUAria2`](commands/Install-WUAria2.md) | Installs Aria2 with Windows Package Manager. |
| [`Install-WUAutoHotkey`](commands/Install-WUAutoHotkey.md) | Installs AutoHotkey with Windows Package Manager. |
| [`Install-WUAutoruns`](commands/Install-WUAutoruns.md) | Installs Autoruns with Windows Package Manager. |
| [`Install-WUBrave`](commands/Install-WUBrave.md) | Installs Brave with Windows Package Manager. |
| [`Install-WUChatGpt`](commands/Install-WUChatGpt.md) | Installs ChatGPT with Windows Package Manager. |
| [`Install-WUChrome`](commands/Install-WUChrome.md) | Installs Google Chrome with Windows Package Manager. |
| [`Install-WUChromeRemoteDesktopHost`](commands/Install-WUChromeRemoteDesktopHost.md) | Installs Chrome Remote Desktop Host with Windows Package Manager. |
| [`Install-WUChromium`](commands/Install-WUChromium.md) | Installs Chromium with Windows Package Manager. |
| [`Install-WUCica`](commands/Install-WUCica.md) | Installs Cica for the current Windows user. |
| [`Install-WUClaudeCode`](commands/Install-WUClaudeCode.md) | Installs Claude Code with Windows Package Manager. |
| [`Install-WUClaudeDesktop`](commands/Install-WUClaudeDesktop.md) | Installs Claude Desktop with Windows Package Manager. |
| [`Install-WUCodex`](commands/Install-WUCodex.md) | Installs Codex CLI with Windows Package Manager. |
| [`Install-WUCopyQ`](commands/Install-WUCopyQ.md) | Installs Copy Q with Windows Package Manager. |
| [`Install-WUCrystalDiskInfo`](commands/Install-WUCrystalDiskInfo.md) | Installs Crystal Disk Info with Windows Package Manager. |
| [`Install-WUCrystalDiskMark`](commands/Install-WUCrystalDiskMark.md) | Installs Crystal Disk Mark with Windows Package Manager. |
| [`Install-WUCuda`](commands/Install-WUCuda.md) | Installs NVIDIA CUDA Toolkit with Windows Package Manager. |
| [`Install-WUCudnn`](commands/Install-WUCudnn.md) | Installs the selected Windows cuDNN package for CUDA. |
| [`Install-WUCursor`](commands/Install-WUCursor.md) | Installs Cursor with Windows Package Manager. |
| [`Install-WUDiscord`](commands/Install-WUDiscord.md) | Installs Discord with Windows Package Manager. |
| [`Install-WUDotNetFrameworkDeveloperPack`](commands/Install-WUDotNetFrameworkDeveloperPack.md) | Installs Dot Net Framework Developer Pack with Windows Package Manager. |
| [`Install-WUDotNetSdk`](commands/Install-WUDotNetSdk.md) | Installs the .NET SDK for a selected major release with Windows Package Manager. |
| [`Install-WUDropbox`](commands/Install-WUDropbox.md) | Installs Dropbox with Windows Package Manager. |
| [`Install-WUEverything`](commands/Install-WUEverything.md) | Installs Everything with Windows Package Manager. |
| [`Install-WUEverythingCli`](commands/Install-WUEverythingCli.md) | Installs Everything Cli with Windows Package Manager. |
| [`Install-WUExifTool`](commands/Install-WUExifTool.md) | Installs Exif Tool with Windows Package Manager. |
| [`Install-WUExpressVpn`](commands/Install-WUExpressVpn.md) | Installs Express Vpn with Windows Package Manager. |
| [`Install-WUFd`](commands/Install-WUFd.md) | Installs Fd with Windows Package Manager. |
| [`Install-WUFfmpeg`](commands/Install-WUFfmpeg.md) | Installs FFmpeg with Windows Package Manager. |
| [`Install-WUFirefox`](commands/Install-WUFirefox.md) | Installs Firefox with Windows Package Manager. |
| [`Install-WUFlaUInspect`](commands/Install-WUFlaUInspect.md) | Installs FlaUInspect with Windows Package Manager. |
| [`Install-WUFlowLauncher`](commands/Install-WUFlowLauncher.md) | Installs Flow Launcher with Windows Package Manager. |
| [`Install-WUFlutterSdk`](commands/Install-WUFlutterSdk.md) | Installs the Flutter SDK on Windows. |
| [`Install-WUFoobar2000`](commands/Install-WUFoobar2000.md) | Installs foobar2000 with Windows Package Manager. |
| [`Install-WUFoobar2000EncoderPack`](commands/Install-WUFoobar2000EncoderPack.md) | Installs Foobar2000Encoder Pack with Windows Package Manager. |
| [`Install-WUGimp`](commands/Install-WUGimp.md) | Installs Gimp with Windows Package Manager. |
| [`Install-WUGit`](commands/Install-WUGit.md) | Installs Git for Windows when the Git command is unavailable. |
| [`Install-WUGitCredentialManager`](commands/Install-WUGitCredentialManager.md) | Installs Git Credential Manager for the current user. |
| [`Install-WUGitHubCli`](commands/Install-WUGitHubCli.md) | Installs GitHub CLI with Windows Package Manager. |
| [`Install-WUGitVersion`](commands/Install-WUGitVersion.md) | Installs GitVersion with Windows Package Manager. |
| [`Install-WUGmic`](commands/Install-WUGmic.md) | Installs the G-MIC plug-in for GIMP. |
| [`Install-WUGo`](commands/Install-WUGo.md) | Installs Go with Windows Package Manager. |
| [`Install-WUGoogleDrive`](commands/Install-WUGoogleDrive.md) | Installs Google Drive with Windows Package Manager. |
| [`Install-WUGoogleJapaneseInput`](commands/Install-WUGoogleJapaneseInput.md) | Installs Google Japanese Input with Windows Package Manager. |
| [`Install-WUGraphviz`](commands/Install-WUGraphviz.md) | Installs Graphviz with Windows Package Manager. |
| [`Install-WUHwInfo`](commands/Install-WUHwInfo.md) | Installs HWiNFO with Windows Package Manager. |
| [`Install-WUImageMagick`](commands/Install-WUImageMagick.md) | Installs ImageMagick with Windows Package Manager. |
| [`Install-WUJDownloader`](commands/Install-WUJDownloader.md) | Installs JDownloader with Windows Package Manager. |
| [`Install-WUJdk`](commands/Install-WUJdk.md) | Installs Temurin JDK with Windows Package Manager. |
| [`Install-WUKLiteCodecPack`](commands/Install-WUKLiteCodecPack.md) | Installs KLite Codec Pack with Windows Package Manager. |
| [`Install-WULine`](commands/Install-WULine.md) | Installs LINE Desktop from the Microsoft Store. |
| [`Install-WUMediaCreationTool`](commands/Install-WUMediaCreationTool.md) | Installs Media Creation Tool with Windows Package Manager. |
| [`Install-WUMegaSync`](commands/Install-WUMegaSync.md) | Installs Mega Sync with Windows Package Manager. |
| [`Install-WUMicrosoftOffice`](commands/Install-WUMicrosoftOffice.md) | Installs Microsoft 365 Apps, or Office with an Office Deployment Tool configuration. |
| [`Install-WUMicrosoftTeams`](commands/Install-WUMicrosoftTeams.md) | Installs Microsoft Teams with Windows Package Manager. |
| [`Install-WUMonaspace`](commands/Install-WUMonaspace.md) | Installs the Monaspace variable fonts for the current user. |
| [`Install-WUMpvNet`](commands/Install-WUMpvNet.md) | Installs mpv.net with Windows Package Manager. |
| [`Install-WUNeeView`](commands/Install-WUNeeView.md) | Installs NeeView with Windows Package Manager. |
| [`Install-WUNodeJs`](commands/Install-WUNodeJs.md) | Installs Node.js with Windows Package Manager. |
| [`Install-WUNordVpn`](commands/Install-WUNordVpn.md) | Installs Nord Vpn with Windows Package Manager. |
| [`Install-WUNotoSansJp`](commands/Install-WUNotoSansJp.md) | Installs the Noto Sans JP variable font for the current user. |
| [`Install-WUNotoSansMonoCjkJp`](commands/Install-WUNotoSansMonoCjkJp.md) | Installs Noto Sans Mono CJK JP for the current Windows user. |
| [`Install-WUNotoSerifJp`](commands/Install-WUNotoSerifJp.md) | Installs the Noto Serif JP variable font for the current user. |
| [`Install-WUNuGet`](commands/Install-WUNuGet.md) | Installs NuGet with Windows Package Manager. |
| [`Install-WUObsStudio`](commands/Install-WUObsStudio.md) | Installs OBS Studio with Windows Package Manager. |
| [`Install-WUOneDrive`](commands/Install-WUOneDrive.md) | Installs OneDrive with Windows Package Manager. |
| [`Install-WUOpenCode`](commands/Install-WUOpenCode.md) | Installs OpenCode with Windows Package Manager. |
| [`Install-WUOpenSshServer`](commands/Install-WUOpenSshServer.md) | Installs the Windows OpenSSH Server optional feature. |
| [`Install-WUOpenSsl`](commands/Install-WUOpenSsl.md) | Installs OpenSSL with Windows Package Manager. |
| [`Install-WUPSScriptAnalyzer`](commands/Install-WUPSScriptAnalyzer.md) | Installs PSScriptAnalyzer from PowerShell Gallery. |
| [`Install-WUPSWindowsUpdate`](commands/Install-WUPSWindowsUpdate.md) | Installs PSWindowsUpdate from PowerShell Gallery. |
| [`Install-WUPhraseExpress`](commands/Install-WUPhraseExpress.md) | Installs Phrase Express with Windows Package Manager. |
| [`Install-WUPicView`](commands/Install-WUPicView.md) | Installs the PicView image viewer. |
| [`Install-WUPipx`](commands/Install-WUPipx.md) | Installs pipx for an existing Python installation. |
| [`Install-WUPlantUml`](commands/Install-WUPlantUml.md) | Installs a PlantUML jar and a Windows command wrapper. |
| [`Install-WUPnpm`](commands/Install-WUPnpm.md) | Installs pnpm with Windows Package Manager. |
| [`Install-WUPostgreSql`](commands/Install-WUPostgreSql.md) | Installs PostgreSQL with Windows Package Manager. |
| [`Install-WUPowerShell`](commands/Install-WUPowerShell.md) | Installs Power Shell with Windows Package Manager. |
| [`Install-WUPython`](commands/Install-WUPython.md) | Installs Python with Windows Package Manager. |
| [`Install-WUQBittorrent`](commands/Install-WUQBittorrent.md) | Installs qBittorrent with Windows Package Manager. |
| [`Install-WUQmkCli`](commands/Install-WUQmkCli.md) | Installs the Windows QMK MSYS environment and QMK CLI. |
| [`Install-WUQmkToolbox`](commands/Install-WUQmkToolbox.md) | Installs QMK Toolbox with Windows Package Manager. |
| [`Install-WURancherDesktop`](commands/Install-WURancherDesktop.md) | Installs Rancher Desktop with Windows Package Manager. |
| [`Install-WURevoUninstaller`](commands/Install-WURevoUninstaller.md) | Installs Revo Uninstaller with Windows Package Manager. |
| [`Install-WURipgrep`](commands/Install-WURipgrep.md) | Installs Ripgrep with Windows Package Manager. |
| [`Install-WURuby`](commands/Install-WURuby.md) | Installs Ruby with Windows Package Manager. |
| [`Install-WURufus`](commands/Install-WURufus.md) | Installs Rufus with Windows Package Manager. |
| [`Install-WURust`](commands/Install-WURust.md) | Installs Rust with Windows Package Manager. |
| [`Install-WUShellCheck`](commands/Install-WUShellCheck.md) | Installs Shell Check with Windows Package Manager. |
| [`Install-WUShfmt`](commands/Install-WUShfmt.md) | Installs Shfmt with Windows Package Manager. |
| [`Install-WUSlack`](commands/Install-WUSlack.md) | Installs Slack with Windows Package Manager. |
| [`Install-WUSourceHanMono`](commands/Install-WUSourceHanMono.md) | Installs the Source Han Mono font collection for the current Windows user. |
| [`Install-WUSourceTree`](commands/Install-WUSourceTree.md) | Installs Source Tree with Windows Package Manager. |
| [`Install-WUSpacedrive`](commands/Install-WUSpacedrive.md) | Installs Spacedrive with Windows Package Manager. |
| [`Install-WUSqlite`](commands/Install-WUSqlite.md) | Installs SQLite with Windows Package Manager. |
| [`Install-WUSystemInformer`](commands/Install-WUSystemInformer.md) | Installs System Informer with Windows Package Manager. |
| [`Install-WUThunderbird`](commands/Install-WUThunderbird.md) | Installs Thunderbird with Windows Package Manager. |
| [`Install-WUTorBrowser`](commands/Install-WUTorBrowser.md) | Installs Tor Browser with Windows Package Manager. |
| [`Install-WUTortoiseSvn`](commands/Install-WUTortoiseSvn.md) | Installs Tortoise Svn with Windows Package Manager. |
| [`Install-WUUdevGothic`](commands/Install-WUUdevGothic.md) | Installs UDEV Gothic for the current Windows user. |
| [`Install-WUUeli`](commands/Install-WUUeli.md) | Installs Ueli with Windows Package Manager. |
| [`Install-WUVisualStudioBuildTools`](commands/Install-WUVisualStudioBuildTools.md) | Installs Visual Studio Build Tools with selected workloads. |
| [`Install-WUVisualStudioCode`](commands/Install-WUVisualStudioCode.md) | Installs Visual Studio Code with Windows Package Manager. |
| [`Install-WUVisualStudioCommunity`](commands/Install-WUVisualStudioCommunity.md) | Installs Visual Studio Community with selected workloads. |
| [`Install-WUWaifu2xExtensionGui`](commands/Install-WUWaifu2xExtensionGui.md) | Installs the latest stable Waifu2x-Extension-GUI portable release. |
| [`Install-WUWebex`](commands/Install-WUWebex.md) | Installs Webex with Windows Package Manager. |
| [`Install-WUWinRar`](commands/Install-WUWinRar.md) | Installs Win Rar with Windows Package Manager. |
| [`Install-WUWinScp`](commands/Install-WUWinScp.md) | Installs WinSCP with Windows Package Manager. |
| [`Install-WUWindowsUpdate`](commands/Install-WUWindowsUpdate.md) | Installs the selected Windows update classification without restarting. |
| [`Install-WUWingetPackage`](commands/Install-WUWingetPackage.md) | Installs an exact package with Windows Package Manager. |
| [`Install-WUWireshark`](commands/Install-WUWireshark.md) | Installs Wireshark with Windows Package Manager. |
| [`Install-WUZoom`](commands/Install-WUZoom.md) | Installs Zoom with Windows Package Manager. |
| [`Invoke-WUDefaultBrowserDownload`](commands/Invoke-WUDefaultBrowserDownload.md) | Downloads a file with the default browser. |
| [`Invoke-WUGitBranchCreate`](commands/Invoke-WUGitBranchCreate.md) | Creates a local Git branch at a specified revision. |
| [`Invoke-WUGitBranchCurrent`](commands/Invoke-WUGitBranchCurrent.md) | Gets the current Git branch name. |
| [`Invoke-WUGitBranchList`](commands/Invoke-WUGitBranchList.md) | Lists local and remote-tracking Git branches. |
| [`Invoke-WUGitCherryPick`](commands/Invoke-WUGitCherryPick.md) | Fetches and applies a specified Git commit. |
| [`Invoke-WUGitCherryPickAbort`](commands/Invoke-WUGitCherryPickAbort.md) | Aborts an in-progress cherry-pick. |
| [`Invoke-WUGitCherryPickContinue`](commands/Invoke-WUGitCherryPickContinue.md) | Continues an in-progress cherry-pick. |
| [`Invoke-WUGitCloneShallow`](commands/Invoke-WUGitCloneShallow.md) | Clones a Git repository with a limited history. |
| [`Invoke-WUGitCommitAmend`](commands/Invoke-WUGitCommitAmend.md) | Amends the latest Git commit and keeps its message. |
| [`Invoke-WUGitCommitCreate`](commands/Invoke-WUGitCommitCreate.md) | Creates a Git commit with the specified message. |
| [`Invoke-WUGitCommitDiscard`](commands/Invoke-WUGitCommitDiscard.md) | Restores selected paths in the index and worktree to HEAD. |
| [`Invoke-WUGitCommitEdit`](commands/Invoke-WUGitCommitEdit.md) | Starts an interactive rebase paused at one selected Git commit. |
| [`Invoke-WUGitCommitPatch`](commands/Invoke-WUGitCommitPatch.md) | Shows the patch introduced by a Git commit. |
| [`Invoke-WUGitCommitRevert`](commands/Invoke-WUGitCommitRevert.md) | Reverts a Git commit. |
| [`Invoke-WUGitCommitRevertWithoutCommit`](commands/Invoke-WUGitCommitRevertWithoutCommit.md) | Reverts a Git commit and leaves the result staged. |
| [`Invoke-WUGitCommitUncommit`](commands/Invoke-WUGitCommitUncommit.md) | Moves HEAD back one commit and keeps the changes staged. |
| [`Invoke-WUGitConfigEnableOriginAllFetch`](commands/Invoke-WUGitConfigEnableOriginAllFetch.md) | Configures origin to fetch all remote branches. |
| [`Invoke-WUGitConfigEnablePruneFetch`](commands/Invoke-WUGitConfigEnablePruneFetch.md) | Enables automatic pruning of stale remote-tracking refs. |
| [`Invoke-WUGitConfigEnableRebaseOnPull`](commands/Invoke-WUGitConfigEnableRebaseOnPull.md) | Enables rebase when Git pulls upstream changes. |
| [`Invoke-WUGitConfigSetDefaultBranch`](commands/Invoke-WUGitConfigSetDefaultBranch.md) | Sets the default branch name for new Git repositories. |
| [`Invoke-WUGitConfigSetEmail`](commands/Invoke-WUGitConfigSetEmail.md) | Sets the email address recorded in Git commits. |
| [`Invoke-WUGitConfigSetHttpBuffer`](commands/Invoke-WUGitConfigSetHttpBuffer.md) | Sets the buffer size in bytes for Git HTTP requests. |
| [`Invoke-WUGitConfigSetUsername`](commands/Invoke-WUGitConfigSetUsername.md) | Sets the author name recorded in Git commits. |
| [`Invoke-WUGitConfigUseCredentialManager`](commands/Invoke-WUGitConfigUseCredentialManager.md) | Selects Git Credential Manager as the global Git credential helper. |
| [`Invoke-WUGitCredentialManagerConfigure`](commands/Invoke-WUGitCredentialManagerConfigure.md) | Configures Git Credential Manager. |
| [`Invoke-WUGitCredentialsRemove`](commands/Invoke-WUGitCredentialsRemove.md) | Removes a saved HTTPS Git credential from the configured credential helper. |
| [`Invoke-WUGitDiffFiles`](commands/Invoke-WUGitDiffFiles.md) | Lists changed Git paths for a revision range or the latest commit. |
| [`Invoke-WUGitDiffPatch`](commands/Invoke-WUGitDiffPatch.md) | Shows the Git patch for a revision range or the latest commit. |
| [`Invoke-WUGitDiffUncommittedFiles`](commands/Invoke-WUGitDiffUncommittedFiles.md) | Lists changed Git paths for uncommitted tracked changes. |
| [`Invoke-WUGitDiffUncommittedPatch`](commands/Invoke-WUGitDiffUncommittedPatch.md) | Shows the Git patch for uncommitted tracked changes. |
| [`Invoke-WUGitFetch`](commands/Invoke-WUGitFetch.md) | Fetches remote Git refs. |
| [`Invoke-WUGitFetchUnshallow`](commands/Invoke-WUGitFetchUnshallow.md) | Fetches the remaining history of a shallow Git repository. |
| [`Invoke-WUGitGlobalIgnoreAdd`](commands/Invoke-WUGitGlobalIgnoreAdd.md) | Adds patterns to the Git ignore file shared by all repositories. |
| [`Invoke-WUGitPullBase`](commands/Invoke-WUGitPullBase.md) | Fast-forwards the base branch and rebases the original branch on it. |
| [`Invoke-WUGitPullRebase`](commands/Invoke-WUGitPullRebase.md) | Pulls remote changes into the current branch with rebase. |
| [`Invoke-WUGitPush`](commands/Invoke-WUGitPush.md) | Pushes a Git branch to a remote. |
| [`Invoke-WUGitPushForceWithLease`](commands/Invoke-WUGitPushForceWithLease.md) | Pushes a Git branch with a lease that checks the recorded remote state. |
| [`Invoke-WUGitRebaseAbort`](commands/Invoke-WUGitRebaseAbort.md) | Aborts an in-progress rebase. |
| [`Invoke-WUGitRebaseBase`](commands/Invoke-WUGitRebaseBase.md) | Rebases a local base branch onto the corresponding remote branch. |
| [`Invoke-WUGitRebaseContinue`](commands/Invoke-WUGitRebaseContinue.md) | Continues an in-progress rebase. |
| [`Invoke-WUGitRemoteDeleteBranch`](commands/Invoke-WUGitRemoteDeleteBranch.md) | Deletes a branch on a Git remote. |
| [`Invoke-WUGitReset`](commands/Invoke-WUGitReset.md) | Resets Git to the specified revision using the selected mode. |
| [`Invoke-WUGitResetRemote`](commands/Invoke-WUGitResetRemote.md) | Resets the current Git branch to the same branch on a remote. |
| [`Invoke-WUGitStashDrop`](commands/Invoke-WUGitStashDrop.md) | Removes a Git stash. |
| [`Invoke-WUGitStashList`](commands/Invoke-WUGitStashList.md) | Lists Git stash entries. |
| [`Invoke-WUGitStashPatch`](commands/Invoke-WUGitStashPatch.md) | Shows the patch saved in a Git stash. |
| [`Invoke-WUGitStashPop`](commands/Invoke-WUGitStashPop.md) | Applies and removes a Git stash. |
| [`Invoke-WUGitStashPush`](commands/Invoke-WUGitStashPush.md) | Saves tracked and untracked changes in a Git stash. |
| [`Invoke-WUGitSubmoduleUpdate`](commands/Invoke-WUGitSubmoduleUpdate.md) | Initializes and updates selected Git submodules. |
| [`Invoke-WUHttpFileDownload`](commands/Invoke-WUHttpFileDownload.md) | Downloads a file over HTTP with automatic resume. |
| [`Invoke-WUNativeCommand`](commands/Invoke-WUNativeCommand.md) | Runs a native executable or batch command and returns its exit status. |
| [`Join-WUUri`](commands/Join-WUUri.md) | Resolves a relative URI against a base URI. |
| [`Merge-WUDirectory`](commands/Merge-WUDirectory.md) | Copies a directory tree into a destination directory. |
| [`New-WUAndroidEmulator`](commands/New-WUAndroidEmulator.md) | Creates an Android virtual device using the latest available Pixel by default. |
| [`New-WUBootableUsbDisk`](commands/New-WUBootableUsbDisk.md) | Writes an ISO image to a USB disk to create UEFI boot media. |
| [`New-WUCmdArgument`](commands/New-WUCmdArgument.md) | Creates a cmd.exe argument string for a Windows batch command. |
| [`New-WURandomString`](commands/New-WURandomString.md) | Creates a cryptographically random string. |
| [`New-WUSshKey`](commands/New-WUSshKey.md) | Creates an SSH key with Windows OpenSSH. |
| [`New-WUTimestampDirectory`](commands/New-WUTimestampDirectory.md) | Creates a directory named with the current local date and time. |
| [`Out-File`](commands/Out-File.md) | Sends formatted output to UTF-8 without BOM and LF by default. |
| [`Register-WUStartupEntry`](commands/Register-WUStartupEntry.md) | Registers a Windows startup entry. |
| [`Remove-WUAndroidEmulator`](commands/Remove-WUAndroidEmulator.md) | Deletes a virtual device from the Android SDK. |
| [`Remove-WUBrokenArchive`](commands/Remove-WUBrokenArchive.md) | Removes an archive with confirmed integrity errors. |
| [`Remove-WUDockerContainer`](commands/Remove-WUDockerContainer.md) | Removes selected Docker containers. |
| [`Remove-WUDockerVolume`](commands/Remove-WUDockerVolume.md) | Removes selected Docker volumes. |
| [`Remove-WUEnvironmentVariable`](commands/Remove-WUEnvironmentVariable.md) | Removes environment variables from selected Process, User, or Machine scopes. |
| [`Remove-WUJfrogConfig`](commands/Remove-WUJfrogConfig.md) | Removes a specified JFrog CLI profile or all profiles. |
| [`Remove-WUKeyboardRemapping`](commands/Remove-WUKeyboardRemapping.md) | Removes Windows keyboard scan code mappings. |
| [`Remove-WUPathEnvironmentVariable`](commands/Remove-WUPathEnvironmentVariable.md) | Removes selected entries from Process, User, or Machine PATH values. |
| [`Remove-WURegistryProperty`](commands/Remove-WURegistryProperty.md) | Removes a registry property. |
| [`Remove-WUVisualStudioCodeUserData`](commands/Remove-WUVisualStudioCodeUserData.md) | Removes the current user data directory for Visual Studio Code. |
| [`Repair-WUUsbDisk`](commands/Repair-WUUsbDisk.md) | Makes offline or read-only USB disks accessible again. |
| [`Repair-WUUsbFileSystem`](commands/Repair-WUUsbFileSystem.md) | Scans or repairs the file system on a USB volume. |
| [`Resolve-WUPath`](commands/Resolve-WUPath.md) | Resolves PowerShell paths with optional single-result enforcement. |
| [`Resolve-WUPathFromParameterSet`](commands/Resolve-WUPathFromParameterSet.md) | Resolves paths selected by a parameter set. |
| [`Restart-WUAndroidAdbServer`](commands/Restart-WUAndroidAdbServer.md) | Restarts the Android Debug Bridge server. |
| [`Restart-WUAndroidDevice`](commands/Restart-WUAndroidDevice.md) | Restarts an Android device. |
| [`Select-WUBoundParameter`](commands/Select-WUBoundParameter.md) | Selects named entries from a bound parameter dictionary. |
| [`Select-WUUsbPartition`](commands/Select-WUUsbPartition.md) | Selects a partition on a USB disk. |
| [`Set-Content`](commands/Set-Content.md) | Replaces content with UTF-8 without BOM and LF by default. |
| [`Set-WUAdvertisingIdMode`](commands/Set-WUAdvertisingIdMode.md) | Sets the Windows advertising ID policy to its default or disabled mode. |
| [`Set-WUAndroidDefaultDevice`](commands/Set-WUAndroidDefaultDevice.md) | Sets the Android device used by ADB in the current process. |
| [`Set-WUCurlCertificate`](commands/Set-WUCurlCertificate.md) | Sets a PEM certificate bundle for curl using CURL_CA_BUNDLE. |
| [`Set-WUEnvironmentVariable`](commands/Set-WUEnvironmentVariable.md) | Sets environment variables in selected Process, User, or Machine scopes. |
| [`Set-WUExplorerFileExtensions`](commands/Set-WUExplorerFileExtensions.md) | Sets whether File Explorer displays file extensions. |
| [`Set-WUExplorerHiddenFiles`](commands/Set-WUExplorerHiddenFiles.md) | Sets whether File Explorer displays hidden files. |
| [`Set-WUFlutterSdkVersion`](commands/Set-WUFlutterSdkVersion.md) | Selects an installed Flutter SDK by its directory. |
| [`Set-WUGoogleDns`](commands/Set-WUGoogleDns.md) | Sets Google Public DNS on a selected network interface. |
| [`Set-WUGoogleJapaneseInputHalfWidthSpace`](commands/Set-WUGoogleJapaneseInputHalfWidthSpace.md) | Sets the space character width for Google Japanese Input. |
| [`Set-WUGoogleJapaneseInputKeymap`](commands/Set-WUGoogleJapaneseInputKeymap.md) | Selects the keymap used by Google Japanese Input. |
| [`Set-WUHostName`](commands/Set-WUHostName.md) | Renames the local Windows computer. |
| [`Set-WUJapaneseImeHalfWidthInput`](commands/Set-WUJapaneseImeHalfWidthInput.md) | Sets Microsoft IME space, number, and alphabet input to half width. |
| [`Set-WUJapaneseKeyboardLayout`](commands/Set-WUJapaneseKeyboardLayout.md) | Sets the physical layout used with the Japanese Microsoft IME. |
| [`Set-WUJavaExtraCaCertificate`](commands/Set-WUJavaExtraCaCertificate.md) | Imports an additional CA certificate into JAVA_HOME&#39;s trust store and configures JAVA_TOOL_OPTIONS. |
| [`Set-WUJdkVersion`](commands/Set-WUJdkVersion.md) | Selects an installed JDK by its directory. |
| [`Set-WUKeyboardRemapping`](commands/Set-WUKeyboardRemapping.md) | Sets a Windows keyboard scan code mapping. |
| [`Set-WUKeyboardRepeat`](commands/Set-WUKeyboardRepeat.md) | Sets the Windows keyboard repeat delay and speed. |
| [`Set-WUNativeCommandEncoding`](commands/Set-WUNativeCommandEncoding.md) | Sets native command input and output encoding to UTF-8. |
| [`Set-WUNodeExtraCaCertificate`](commands/Set-WUNodeExtraCaCertificate.md) | Sets the Node.js extra CA certificate environment variable. |
| [`Set-WUPnpmStoreDirectory`](commands/Set-WUPnpmStoreDirectory.md) | Sets the pnpm store location for a user or a project. |
| [`Set-WUPointerSpeed`](commands/Set-WUPointerSpeed.md) | Sets the Windows pointer speed for a mouse or Precision Touchpad. |
| [`Set-WUProgressPreference`](commands/Set-WUProgressPreference.md) | Sets the progress preference of the current PowerShell session. |
| [`Set-WURegistryProperty`](commands/Set-WURegistryProperty.md) | Sets a registry property. |
| [`Set-WURubyVersion`](commands/Set-WURubyVersion.md) | Selects an installed Ruby by its directory. |
| [`Set-WUSshConfig`](commands/Set-WUSshConfig.md) | Sets one supported SSH option for a host. |
| [`Set-WUStaticIPAddress`](commands/Set-WUStaticIPAddress.md) | Assigns a static IPv4 address to a Windows network interface. |
| [`Set-WUTaskbarAlignment`](commands/Set-WUTaskbarAlignment.md) | Sets the Windows 11 taskbar alignment. |
| [`Set-WUTaskbarSearchMode`](commands/Set-WUTaskbarSearchMode.md) | Sets the Windows 11 taskbar search mode. |
| [`Set-WUWheelScrollLines`](commands/Set-WUWheelScrollLines.md) | Sets the number of lines per mouse wheel step. |
| [`Set-WUWindowsAnimation`](commands/Set-WUWindowsAnimation.md) | Sets client-area animations for Windows applications. |
| [`Set-WUWindowsUpdateNotificationLevel`](commands/Set-WUWindowsUpdateNotificationLevel.md) | Sets the Windows Update notification level. |
| [`Split-WUNewLine`](commands/Split-WUNewLine.md) | Splits text into lines at LF or CRLF newlines. |
| [`Start-WUAndroidAdbServer`](commands/Start-WUAndroidAdbServer.md) | Starts the Android Debug Bridge server. |
| [`Start-WUAndroidEmulator`](commands/Start-WUAndroidEmulator.md) | Starts one or more local Android virtual devices. |
| [`Start-WUAndroidScreenCapture`](commands/Start-WUAndroidScreenCapture.md) | Saves Android screenshots at regular intervals. |
| [`Start-WUDockerContainer`](commands/Start-WUDockerContainer.md) | Starts Docker containers. |
| [`Start-WUHostPacketCapture`](commands/Start-WUHostPacketCapture.md) | Captures local Windows network traffic for a selected host. |
| [`Start-WUPSScriptAsAdmin`](commands/Start-WUPSScriptAsAdmin.md) | Starts a PowerShell script as an administrator. |
| [`Stop-WUAndroidAdbServer`](commands/Stop-WUAndroidAdbServer.md) | Stops the Android Debug Bridge server. |
| [`Stop-WUAndroidEmulator`](commands/Stop-WUAndroidEmulator.md) | Stops a running Android emulator by its ADB serial. |
| [`Stop-WUDockerContainer`](commands/Stop-WUDockerContainer.md) | Stops selected Docker containers. |
| [`Test-WUAndroidEmulatorPort`](commands/Test-WUAndroidEmulatorPort.md) | Tests whether Android emulator console ports are available. |
| [`Test-WUArchive`](commands/Test-WUArchive.md) | Tests the integrity of an archive file. |
| [`Test-WUCommand`](commands/Test-WUCommand.md) | Tests whether a command is available. |
| [`Test-WUNewWindowsFeatureUpdate`](commands/Test-WUNewWindowsFeatureUpdate.md) | Checks whether Windows Update offers a Windows 11 feature update. |
| [`Test-WUPSScript`](commands/Test-WUPSScript.md) | Tests PowerShell script syntax. |
| [`Test-WUPathProperty`](commands/Test-WUPathProperty.md) | Tests whether PowerShell paths exist and match optional item type requirements. |
| [`Unregister-WUStartupEntry`](commands/Unregister-WUStartupEntry.md) | Unregisters a Windows startup entry. |
| [`Update-WUProcessEnvironment`](commands/Update-WUProcessEnvironment.md) | Reloads Machine and User environment variables into the current PowerShell process. |
| [`Update-WUSshConfig`](commands/Update-WUSshConfig.md) | Updates a managed SSH client host entry. |
| [`Wait-WUAndroidDevice`](commands/Wait-WUAndroidDevice.md) | Waits until an Android device is ready for ADB commands. |
| [`Wait-WUAndroidDevicePath`](commands/Wait-WUAndroidDevicePath.md) | Waits until a path exists on an Android device. |
| [`Watch-WUAndroidLog`](commands/Watch-WUAndroidLog.md) | Follows the logs on an Android device. |
| [`Watch-WUDockerContainerLog`](commands/Watch-WUDockerContainerLog.md) | Follows logs from a Docker container. |
| [`Write-WUUsbDiskImage`](commands/Write-WUUsbDiskImage.md) | Writes a raw disk image to a specifically identified USB disk. |

Read the complete help for a command with:

```powershell
Get-Help -Name '<CommandName>' -Full
```

Find commands by name with:

```powershell
Get-Command -Module 'PSWinUtil' -Name '*Android*'
```
