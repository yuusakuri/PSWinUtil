# Command reference

The following table is generated from the exported commands and their comment-based help.

| Command | Synopsis |
| --- | --- |

Read the complete help for a command with:

```powershell
Get-Help -Name '<CommandName>' -Full
```

Find commands by name with:

```powershell
Get-Command -Module 'PSWinUtil' -Name '*Android*'
```
| `Add-Content` | Appends content with UTF-8 without BOM and LF by default. |
| `Add-WUPathEnvironmentVariable` | Adds paths to the PATH environment variable. |
| `Assert-WUCommand` | Throws when a named command is unavailable on PATH. |
| `Assert-WUPathProperty` | Validates resolved PowerShell paths against existence and item type requirements. |
| `Assert-WUPSScript` | Throws when a PowerShell script has syntax errors. |
| `Compare-WUPath` | Compares two PATH environment variable items. |
| `Convert-WUUri` | Converts a URI by removing selected components. |
| `ConvertTo-WUCmdArgument` | Quotes supported argument values for a Windows batch command. |
| `ConvertTo-WUCommandLineArgument` | Quotes an argument for a Windows executable command line. |
| `ConvertTo-WUFullPath` | Converts file system paths to fully qualified paths. |
| `ConvertTo-WUNativeCommandArgument` | Converts values for native command arguments. |
| `ConvertTo-WUPSStringLiteral` | Converts strings to PowerShell string literals. |
| `Disable-WUAppLaunchTracking` | Disables application launch tracking. |
| `Disable-WUAppSuggestions` | Disables application suggestions. |
| `Disable-WUClassicContextMenu` | Disables the classic Windows 11 Explorer context menu. |
| `Disable-WUCommandOverride` | Disables command overrides. |
| `Disable-WUDarkMode` | Disables dark mode. |
| `Disable-WUDeviceSetupSuggestions` | Disables device setup suggestions. |
| `Disable-WUEdgeFirstRunExperience` | Disables the Microsoft Edge first-run experience. |
| `Disable-WUFileHistory` | Disables File History. |
| `Disable-WULockScreen` | Disables the lock screen. |
| `Disable-WULockWorkstation` | Disables workstation locking. |
| `Disable-WULongPaths` | Disables long Windows paths. |
| `Disable-WURequireSignInOnWakeup` | Disables sign-in after wakeup. |
| `Disable-WUSaveZoneInformation` | Disables download zone information. |
| `Disable-WUSmartScreenInShell` | Disables SmartScreen in the Windows shell. |
| `Disable-WUUac` | Disables User Account Control. |
| `Disable-WUWebsiteAccessToLanguageList` | Disables website access to the language list. |
| `Disable-WUWidgets` | Disables Windows widgets. |
| `Disable-WUWindowsAutoLogon` | Disables Windows auto logon. |
| `Disable-WUWindowsHelloForBusiness` | Disables Windows Hello for Business. |
| `Disable-WUWindowsMediaPlayerFirstUseDialogBoxes` | Disables Windows Media Player first-use dialog boxes. |
| `Disable-WUWindowsSecurityAllNotifications` | Disables all Windows Security notifications. |
| `Disable-WUWindowsSecurityNonCriticalNotifications` | Disables non-critical Windows Security notifications. |
| `Edit-WUSshKey` | Changes an SSH key passphrase or comment. |
| `Enable-WUAppLaunchTracking` | Enables application launch tracking. |
| `Enable-WUAppSuggestions` | Enables application suggestions. |
| `Enable-WUClassicContextMenu` | Enables the classic Windows 11 Explorer context menu. |
| `Enable-WUCommandOverride` | Enables command overrides. |
| `Enable-WUDarkMode` | Enables dark mode. |
| `Enable-WUDeviceSetupSuggestions` | Enables device setup suggestions. |
| `Enable-WUEdgeFirstRunExperience` | Enables the Microsoft Edge first-run experience. |
| `Enable-WUFileHistory` | Enables File History. |
| `Enable-WULockScreen` | Enables the lock screen. |
| `Enable-WULockWorkstation` | Enables workstation locking. |
| `Enable-WULongPaths` | Enables long Windows paths. |
| `Enable-WURequireSignInOnWakeup` | Enables sign-in after wakeup. |
| `Enable-WUSaveZoneInformation` | Enables download zone information. |
| `Enable-WUSmartScreenInShell` | Enables SmartScreen in the Windows shell. |
| `Enable-WUUac` | Enables User Account Control. |
| `Enable-WUWebsiteAccessToLanguageList` | Enables website access to the language list. |
| `Enable-WUWidgets` | Enables Windows widgets. |
| `Enable-WUWindowsAutoLogon` | Enables Windows auto logon. |
| `Enable-WUWindowsHelloForBusiness` | Enables Windows Hello for Business. |
| `Enable-WUWindowsMediaPlayerFirstUseDialogBoxes` | Enables Windows Media Player first-use dialog boxes. |
| `Enable-WUWindowsSecurityAllNotifications` | Enables all Windows Security notifications. |
| `Enable-WUWindowsSecurityNonCriticalNotifications` | Enables non-critical Windows Security notifications. |
| `Format-WUUsbDisk` | Erases a USB disk and formats it as one volume. |
| `Get-Content` | Gets content with UTF-8 as the default file encoding. |
| `Get-SystemArchitecture` | Gets the Windows system architecture. |
| `Get-WUAndroidDevice` | Gets Android hardware profile IDs that can be used to create virtual devices. |
| `Get-WUAndroidEmulator` | Lists Android virtual device names that the emulator can start. |
| `Get-WUAndroidEmulatorPort` | Gets available Android emulator console ports. |
| `Get-WUAndroidSystemImage` | Gets available Android system image packages. |
| `Get-WUEnvironmentVariable` | Reads environment variable values from Process, User, or Machine scope. |
| `Get-WUFileTreeWithContent` | Lists a file tree and reads UTF-8 text content for each file. |
| `Get-WUFlutterSdkUrl` | Gets a Flutter SDK download URL for Windows. |
| `Get-WUKeyboardRemapping` | Reads configured Windows keyboard scan code remappings. |
| `Get-WURegistryProperty` | Reads a named registry value and its registry data type. |
| `Get-WURegistrySetting` | Gets a Windows registry setting state. |
| `Get-WUStartupEntry` | Gets Windows startup entries. |
| `Get-WUWindowsAutoLogon` | Reads the Windows automatic logon configuration. |
| `Install-WUAndroidBuildTool` | Installs an Android SDK Build Tools package. |
| `Install-WUAndroidCommandLineTool` | Installs the Android SDK Command-Line Tools package. |
| `Install-WUAndroidEmulator` | Installs the Android Emulator package when it is missing or a version is requested. |
| `Install-WUAndroidPlatformTool` | Installs the Android Platform Tools package when it is missing or a version is requested. |
| `Install-WUAndroidSdk` | Installs Android CLI, SDK Platform, Build Tools, Platform Tools, Emulator, and Command-Line Tools. |
| `Install-WUAndroidSdkPlatform` | Installs an Android SDK Platform package for an API level. |
| `Install-WUFlutterSdk` | Installs the Flutter SDK on Windows. |
| `Install-WUGit` | Installs Git for Windows when the Git command is unavailable. |
| `Install-WUGitHubCli` | Installs GitHub CLI with Windows Package Manager. |
| `Install-WUWingetPackage` | Installs an exact package with Windows Package Manager. |
| `Invoke-WUDefaultBrowserDownload` | Downloads a file with the default browser. |
| `Invoke-WUGitBranchCreate` | Creates a local Git branch at a specified revision. |
| `Invoke-WUGitBranchCurrent` | Gets the current Git branch name. |
| `Invoke-WUGitBranchList` | Lists local and remote-tracking Git branches. |
| `Invoke-WUGitCherryPick` | Fetches and applies a specified Git commit. |
| `Invoke-WUGitCherryPickAbort` | Aborts an in-progress cherry-pick. |
| `Invoke-WUGitCherryPickContinue` | Continues an in-progress cherry-pick. |
| `Invoke-WUGitCloneShallow` | Clones a Git repository with a limited history. |
| `Invoke-WUGitCommitAmend` | Amends the latest Git commit and keeps its message. |
| `Invoke-WUGitCommitCreate` | Creates a Git commit with the specified message. |
| `Invoke-WUGitCommitDiscard` | Restores selected paths in the index and worktree to HEAD. |
| `Invoke-WUGitCommitPatch` | Shows the patch introduced by a Git commit. |
| `Invoke-WUGitCommitRevert` | Reverts a Git commit. |
| `Invoke-WUGitCommitRevertWithoutCommit` | Reverts a Git commit and leaves the result staged. |
| `Invoke-WUGitCommitUncommit` | Moves HEAD back one commit and keeps the changes staged. |
| `Invoke-WUGitConfigEnableOriginAllFetch` | Configures origin to fetch all remote branches. |
| `Invoke-WUGitConfigEnablePruneFetch` | Enables automatic pruning of stale remote-tracking refs. |
| `Invoke-WUGitConfigEnableRebaseOnPull` | Enables rebase when Git pulls upstream changes. |
| `Invoke-WUGitConfigSetDefaultBranch` | Sets the default branch name for new Git repositories. |
| `Invoke-WUGitConfigSetEmail` | Sets the email address recorded in Git commits. |
| `Invoke-WUGitConfigSetHttpBuffer` | Sets the buffer size in bytes for Git HTTP requests. |
| `Invoke-WUGitConfigSetUsername` | Sets the author name recorded in Git commits. |
| `Invoke-WUGitConfigUseCredentialManager` | Selects Git Credential Manager as the global Git credential helper. |
| `Invoke-WUGitCredentialManagerConfigure` | Configures Git Credential Manager. |
| `Invoke-WUGitDiffFiles` | Lists changed Git paths for a revision range or the latest commit. |
| `Invoke-WUGitDiffPatch` | Shows the Git patch for a revision range or the latest commit. |
| `Invoke-WUGitDiffUncommittedFiles` | Lists changed Git paths for uncommitted tracked changes. |
| `Invoke-WUGitDiffUncommittedPatch` | Shows the Git patch for uncommitted tracked changes. |
| `Invoke-WUGitFetch` | Fetches remote Git refs. |
| `Invoke-WUGitFetchUnshallow` | Fetches the remaining history of a shallow Git repository. |
| `Invoke-WUGitGlobalIgnoreAdd` | Adds patterns to the Git ignore file shared by all repositories. |
| `Invoke-WUGitPullBase` | Fast-forwards the base branch and rebases the original branch on it. |
| `Invoke-WUGitPullRebase` | Pulls remote changes into the current branch with rebase. |
| `Invoke-WUGitPush` | Pushes a Git branch to a remote. |
| `Invoke-WUGitPushForceWithLease` | Pushes a Git branch with a lease that checks the recorded remote state. |
| `Invoke-WUGitRebaseAbort` | Aborts an in-progress rebase. |
| `Invoke-WUGitRebaseBase` | Rebases a local base branch onto the corresponding remote branch. |
| `Invoke-WUGitRebaseContinue` | Continues an in-progress rebase. |
| `Invoke-WUGitRemoteDeleteBranch` | Deletes a branch on a Git remote. |
| `Invoke-WUGitReset` | Resets Git to the specified revision using the selected mode. |
| `Invoke-WUGitResetRemote` | Resets the current Git branch to the same branch on a remote. |
| `Invoke-WUGitStashDrop` | Removes a Git stash. |
| `Invoke-WUGitStashList` | Lists Git stash entries. |
| `Invoke-WUGitStashPatch` | Shows the patch saved in a Git stash. |
| `Invoke-WUGitStashPop` | Applies and removes a Git stash. |
| `Invoke-WUGitStashPush` | Saves tracked and untracked changes in a Git stash. |
| `Invoke-WUGitSubmoduleUpdate` | Initializes and updates selected Git submodules. |
| `Invoke-WUHttpFileDownload` | Downloads a file over HTTP with automatic resume. |
| `Invoke-WUNativeCommand` | Runs a native executable or batch command and returns its exit status. |
| `Join-WUUri` | Resolves a relative URI against a base URI. |
| `New-WUAndroidEmulator` | Creates an Android virtual device using the latest available Pixel by default. |
| `New-WUBootableUsbDisk` | Writes an ISO image to a USB disk to create UEFI boot media. |
| `New-WUCmdArgument` | Creates a cmd.exe argument string for a Windows batch command. |
| `New-WURandomString` | Creates a cryptographically random string. |
| `New-WUSshKey` | Creates an SSH key with Windows OpenSSH. |
| `Out-File` | Sends formatted output to UTF-8 without BOM and LF by default. |
| `Register-WUStartupEntry` | Registers a Windows startup entry. |
| `Remove-WUEnvironmentVariable` | Removes environment variables from selected Process, User, or Machine scopes. |
| `Remove-WUKeyboardRemapping` | Removes Windows keyboard scan code mappings. |
| `Remove-WUPathEnvironmentVariable` | Removes selected entries from Process, User, or Machine PATH values. |
| `Remove-WURegistryProperty` | Removes a registry property. |
| `Repair-WUUsbDisk` | Makes offline or read-only USB disks accessible again. |
| `Resolve-WUPath` | Resolves PowerShell paths with optional single-result enforcement. |
| `Resolve-WUPathFromParameterSet` | Resolves paths selected by a parameter set. |
| `Select-WUBoundParameter` | Selects named entries from a bound parameter dictionary. |
| `Set-Content` | Replaces content with UTF-8 without BOM and LF by default. |
| `Set-WUAdvertisingIdMode` | Sets the Windows advertising ID policy to its default or disabled mode. |
| `Set-WUEnvironmentVariable` | Sets environment variables in selected Process, User, or Machine scopes. |
| `Set-WUJapaneseImeHalfWidthInput` | Sets Microsoft IME space, number, and alphabet input to half width. |
| `Set-WUJapaneseKeyboardLayout` | Sets the physical layout used with the Japanese Microsoft IME. |
| `Set-WUJavaExtraCaCertificate` | Imports an additional CA certificate into JAVA_HOME&#39;s trust store and configures JAVA_TOOL_OPTIONS. |
| `Set-WUKeyboardRemapping` | Sets a Windows keyboard scan code mapping. |
| `Set-WUNativeCommandEncoding` | Sets native command input and output encoding to UTF-8. |
| `Set-WUNodeExtraCaCertificate` | Sets the Node.js extra CA certificate environment variable. |
| `Set-WUProgressPreference` | Sets the progress preference of the current PowerShell session. |
| `Set-WURegistryProperty` | Sets a registry property. |
| `Set-WUTaskbarAlignment` | Sets the Windows 11 taskbar alignment. |
| `Set-WUTaskbarSearchMode` | Sets the Windows 11 taskbar search mode. |
| `Set-WUWindowsUpdateNotificationLevel` | Sets the Windows Update notification level. |
| `Split-WUNewLine` | Splits text into lines at LF or CRLF newlines. |
| `Start-WUAndroidEmulator` | Starts one or more local Android virtual devices. |
| `Start-WUPSScriptAsAdmin` | Starts a PowerShell script as an administrator. |
| `Test-WUAndroidEmulatorPort` | Tests whether Android emulator console ports are available. |
| `Test-WUCommand` | Tests whether a command is available. |
| `Test-WUPathProperty` | Tests whether PowerShell paths exist and match optional item type requirements. |
| `Test-WUPSScript` | Tests PowerShell script syntax. |
| `Unregister-WUStartupEntry` | Unregisters a Windows startup entry. |
| `Update-WUProcessEnvironment` | Reloads Machine and User environment variables into the current PowerShell process. |
