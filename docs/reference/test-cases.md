# Test case specification

English | [日本語](test-cases.ja.md)

Each test case is an `It` block of the tests. `.\dev.ps1 docs` generates this document from the tests.

## Test procedure

Run each test case on its own. `.\dev.ps1 verify` runs the test cases except those in `*.NetworkIntegration.Tests.ps1`, which `.\dev.ps1 test-network-integration` runs.

## Test cases

### Unit tests

#### [AdditionalInstallers.Tests.ps1](../../tests/unit/AdditionalInstallers.Tests.ps1)

| ID | Target | Purpose | Inputs |
| --- | --- | --- | --- |
| TC-960dfb1c | Additional Windows installation commands | selects the requested .NET SDK package |  |
| TC-98fbd58c | Additional Windows installation commands | does not download a QMK installer under WhatIf |  |
| TC-2e7ad85e | Additional Windows installation commands | uses the requested Python executable and skips PATH modification on request |  |
| TC-9f5cfb68 | Additional Windows installation commands | defaults to the .NET 10 SDK package |  |

#### [AndroidDeviceCommands.Tests.ps1](../../tests/unit/AndroidDeviceCommands.Tests.ps1)

| ID | Target | Purpose | Inputs |
| --- | --- | --- | --- |
| TC-68d49818 | Android device commands | starts, stops, and restarts the ADB server |  |
| TC-2e1e49f5 | Android device commands | copies a file to a device and back |  |
| TC-e1226c82 | Android device commands | refuses to push a missing file |  |
| TC-a0b1c459 | Android device commands | clears the log and restarts the selected device |  |
| TC-9e34eebd | Android device commands | selects a ready device as the default for this process |  |
| TC-902d2b0b | Android device commands | refuses a default device that is &lt;Case&gt; | Case=not authorized, Serial=R58M12345<br>Case=not connected, Serial=emulator-5556<br>Case=named with different letter case, Serial=EMULATOR-5554 |
| TC-a2d8d974 | Android device commands | changes nothing with WhatIf |  |
| TC-9a9cb1c3 | Android device commands &gt; Wait-WUAndroidDevice | returns the first ready device, or the requested one |  |
| TC-2b987c1a | Android device commands &gt; Wait-WUAndroidDevice | gives up after the timeout when the device never becomes ready |  |
| TC-8bc2cc9c | Android device commands &gt; Wait-WUAndroidDevice | rejects a timeout of &lt;TimeoutSeconds&gt; seconds | TimeoutSeconds=0<br>TimeoutSeconds=86401 |
| TC-56488271 | Install-WUAndroidSdkPlatform | installs &lt;Expected&gt; when the platform is &lt;State&gt; and a package version is &lt;Requested&gt; | Expected=platforms/android-36, PackageVersion=$null, Requested=not given, State=missing<br>Expected=platforms/android-36@36.1.0 (forced), PackageVersion=36.1.0, Requested=given, State=missing<br>Expected=$null, PackageVersion=$null, Requested=not given, State=installed<br>Expected=platforms/android-36@36.1.0 (forced), PackageVersion=36.1.0, Requested=given, State=installed |
| TC-43e17f6c | Install-WUAndroidSdkPlatform | installs nothing with WhatIf |  |

#### [AndroidDeviceOperations.Tests.ps1](../../tests/unit/AndroidDeviceOperations.Tests.ps1)

| ID | Target | Purpose | Inputs |
| --- | --- | --- | --- |
| TC-3d3adb80 | Android device operations | returns the first ready device without changing hardware profile behavior |  |
| TC-34c1bb36 | Android device operations | targets the specified device for log retrieval |  |
| TC-a8ca5d28 | Android device operations | waits for a device path with &lt;Selection&gt; selection | Parameters=Hashtable, Selection=automatic<br>Parameters=Hashtable, Selection=explicit |
| TC-50494000 | Android device operations | does not stop an emulator under WhatIf |  |

#### [AndroidSdk.Tests.ps1](../../tests/unit/AndroidSdk.Tests.ps1)

| ID | Target | Purpose | Inputs |
| --- | --- | --- | --- |
| TC-ccb49a06 | Android SDK availability | makes the latest stable SDK usable in the configured location |  |
| TC-1e438ee7 | Android SDK availability | returns all stable package versions or only the latest version |  |
| TC-14b0a1f8 | Android SDK availability | installs into the standard Windows SDK location when ANDROID_HOME is unset |  |
| TC-2a752e7b | Android SDK availability | makes a requested API and Build Tools version usable |  |
| TC-cb551f2e | Android SDK availability | preserves existing SDK data without downloading installed components again |  |
| TC-7e3a9170 | Android SDK availability | restores a missing SDK component while preserving the others | MissingPath=platform-tools/adb.exe<br>MissingPath=platforms/android-36/android.jar<br>MissingPath=build-tools/36.0.0/aapt2.exe<br>MissingPath=emulator/emulator.exe<br>MissingPath=cmdline-tools/latest/bin/sdkmanager.bat |
| TC-25448d66 | Android SDK availability | leaves SDK files and environment settings unchanged when previewing installation |  |
| TC-585580b7 | Android SDK availability | uses ANDROID_HOME without a conflicting deprecated SDK root after installation |  |
| TC-222f987b | Android SDK availability | uses available tools from another SDK without requiring duplicate executables |  |
| TC-1fafe885 | Android SDK availability | reports an unavailable emulator instead of returning a usable SDK |  |
| TC-8d86c319 | Android SDK availability | does not overwrite an unrelated latest directory |  |
| TC-83f85236 | Android SDK availability | reports an unavailable stable SDK before downloading components | Catalog=@(platforms/android-37-beta1 1.0.0 preview)<br>Catalog=@(platforms/android-36 2.0.0 stable, build-tools/37.0.0-rc1 37.0.0-rc.1 preview) |

#### [ArchiveAndDirectory.Tests.ps1](../../tests/unit/ArchiveAndDirectory.Tests.ps1)

| ID | Target | Purpose | Inputs |
| --- | --- | --- | --- |
| TC-9f169cbe | Archive and directory commands | does not treat a locked archive as confirmed corruption |  |
| TC-1c599b26 | Archive and directory commands | keeps archives whose paths contain diagnostic text |  |
| TC-294b52d9 | Archive and directory commands | recognizes an explicit CRC failure when testing an archive |  |
| TC-b1a368d7 | Archive and directory commands | imports quoted values without consuming quotes in comments |  |
| TC-3c5678ae | Archive and directory commands | passes the archive, destination, and selected entries to tar |  |
| TC-04acc020 | Archive and directory commands | requires Recurse to use an archive directory input |  |
| TC-7dfcdc37 | Archive and directory commands | returns content differences for files with the same name and length |  |
| TC-73417087 | Archive and directory commands | mirrors archive folders when the source directory ends with a separator |  |

#### [BoundParameter.Tests.ps1](../../tests/unit/BoundParameter.Tests.ps1)

| ID | Target | Purpose | Inputs |
| --- | --- | --- | --- |
| TC-bf306635 | Select-WUBoundParameter | returns only requested entries that exist |  |
| TC-9d9c4bd3 | Select-WUBoundParameter | preserves a null value for an existing entry |  |
| TC-7fa6aadf | Select-WUBoundParameter | returns an empty hashtable when no requested entry exists |  |

#### [CommandAvailability.Tests.ps1](../../tests/unit/CommandAvailability.Tests.ps1)

| ID | Target | Purpose | Inputs |
| --- | --- | --- | --- |
| TC-7320b62f | Command availability helpers | returns true only for an available command |  |
| TC-ffa5a704 | Command availability helpers | returns one result for each command name |  |
| TC-0f2f7bcc | Command availability helpers | asserts an available command and reports a missing command |  |
| TC-777a3d9e | Command availability helpers | asserts multiple available commands |  |

#### [CommandLineArgument.Tests.ps1](../../tests/unit/CommandLineArgument.Tests.ps1)

| ID | Target | Purpose | Inputs |
| --- | --- | --- | --- |
| TC-1c9de4b0 | ConvertTo-WUCommandLineArgument | preserves an argument that does not require quotes |  |
| TC-fd3464d0 | ConvertTo-WUCommandLineArgument | represents an empty argument |  |
| TC-f61acb7b | ConvertTo-WUCommandLineArgument | quotes spaces and trailing backslashes |  |
| TC-0afad560 | ConvertTo-WUCommandLineArgument | escapes a quotation mark inside an argument |  |
| TC-6b4284b3 | ConvertTo-WUCommandLineArgument | quotes an argument when requested |  |
| TC-b0c930fa | ConvertTo-WUCommandLineArgument | rejects a null character |  |

#### [ConfigurationCommands.Tests.ps1](../../tests/unit/ConfigurationCommands.Tests.ps1)

| ID | Target | Purpose | Inputs |
| --- | --- | --- | --- |
| TC-1eb66e02 | Windows configuration commands | only changes the requested power source |  |
| TC-01b84e42 | Windows configuration commands | uses notification before download when automatic updates are disabled |  |
| TC-c8835577 | Windows configuration commands | does not update the machine policy when WhatIf is set |  |
| TC-1771f5ac | Windows configuration commands | removes &lt;Selection&gt; with the supported noninteractive JFrog command | Arguments=config remove --quiet, Params=Hashtable, Selection=every profile<br>Arguments=config remove --quiet dev, Params=Hashtable, Selection=one profile |
| TC-80ff704c | Windows configuration commands | sets a project store from the PowerShell location |  |
| TC-4ee683f3 | Windows configuration commands | rejects Schannel before changing the environment |  |
| TC-76e220c3 | Windows configuration commands | does not remove a JFrog profile when WhatIf is set |  |

#### [ConfiguredInstallers.Tests.ps1](../../tests/unit/ConfiguredInstallers.Tests.ps1)

| ID | Target | Purpose | Inputs |
| --- | --- | --- | --- |
| TC-b843abfd | Visual Studio installers | passes the selected workloads and configuration to the &lt;Edition&gt; setup | Command=Install-WUVisualStudioCommunity, Edition=Community, PackageId=Microsoft.VisualStudio.2022.Community<br>Command=Install-WUVisualStudioBuildTools, Edition=Build Tools, PackageId=Microsoft.VisualStudio.2022.BuildTools |
| TC-aef0c39b | Visual Studio installers | refuses a configuration file that is not a .vsconfig file and a workload that looks like an option |  |
| TC-1d830ca3 | Visual Studio installers | installs nothing with WhatIf |  |
| TC-a080c97b | Install-WUMicrosoftOffice | runs the given Office Deployment Tool with the configuration |  |
| TC-298c9b5f | Install-WUMicrosoftOffice | installs the Office Deployment Tool first when no setup path is given |  |
| TC-02393f9e | Install-WUMicrosoftOffice | refuses a configuration that is not an XML file |  |
| TC-fd331bc0 | Install-WUMicrosoftOffice | installs nothing with WhatIf |  |
| TC-8e560a38 | Install-WUOpenSshServer | adds the capability and, on request, starts the service automatically |  |
| TC-9bb131e4 | Install-WUOpenSshServer | does not add an installed capability again or touch the service without StartService |  |
| TC-081969eb | Install-WUOpenSshServer | changes nothing with WhatIf |  |
| TC-f57423e6 | Downloaded tool installers | installs PlantUML with a command wrapper on PATH |  |
| TC-a0493bd2 | Downloaded tool installers | installs alt-ime-ahk only from an archive with the published checksum |  |
| TC-6c831d2a | Downloaded tool installers | downloads nothing with WhatIf |  |
| TC-60835b6a | Install-WUGitCredentialManager | installs the &lt;Variant&gt; user installer silently on &lt;Architecture&gt; | Architecture=AMD64, Variant=x64<br>Architecture=ARM64, Variant=arm64 |
| TC-c8429442 | Install-WUGitCredentialManager | does nothing when Git Credential Manager already runs |  |
| TC-08d6aca1 | Install-WUGitCredentialManager | refuses an architecture without a package |  |
| TC-8af3d464 | Install-WUGitCredentialManager | installs nothing with WhatIf |  |

#### [ConfirmAction.Tests.ps1](../../tests/unit/ConfirmAction.Tests.ps1)

| ID | Target | Purpose | Inputs |
| --- | --- | --- | --- |
| TC-3de067ee | Confirm-WUAction | offers Yes and No with No as the default |  |
| TC-4e9ea6f4 | Confirm-WUAction | returns true when Yes is selected |  |
| TC-c6f99e88 | Confirm-WUAction | selects Yes on Enter when Yes is the default |  |

#### [DeveloperTools.Tests.ps1](../../tests/unit/DeveloperTools.Tests.ps1)

| ID | Target | Purpose | Inputs |
| --- | --- | --- | --- |
| TC-9ada036d | Get-WURustVersion | returns stable versions from every page and skips other tags |  |
| TC-09104575 | Get-WURustVersion | returns the latest release with Latest |  |
| TC-84f7545e | Get-WUSshPrivateKeyFile | returns only files that start like a private key |  |
| TC-0064db26 | Get-WUSshPrivateKeyFile | skips a file link even when it points to a private key |  |
| TC-95e412f7 | SSH agent and Corepack commands | adds a key &lt;Case&gt; | Case=without a lifetime, Lifetime=$null, Parameters=Hashtable<br>Case=for one second, Lifetime=1, Parameters=Hashtable |
| TC-724f946c | SSH agent and Corepack commands | refuses a directory and a zero lifetime |  |
| TC-1de2b013 | SSH agent and Corepack commands | enables Corepack |  |
| TC-3ab971c1 | SSH agent and Corepack commands | changes nothing with WhatIf |  |

#### [DevelopmentVersions.Tests.ps1](../../tests/unit/DevelopmentVersions.Tests.ps1)

| ID | Target | Purpose | Inputs |
| --- | --- | --- | --- |
| TC-5e474bcf | Development tool versions | returns the first stable version from WinGet |  |
| TC-acbe2dd5 | Development tool versions | accepts numeric RubyInstaller revisions as stable versions |  |
| TC-c6fdc179 | Development tool versions | moves an older &lt;Command&gt; bin ahead of the currently selected version | Command=Set-WUJdkVersion, Executables=@(java.exe, javac.exe)<br>Command=Set-WURubyVersion, Executables=@(ruby.exe)<br>Command=Set-WUFlutterSdkVersion, Executables=@(flutter.bat) |
| TC-61afe345 | Development tool versions | filters Flutter releases to the requested architecture and channel |  |

#### [DockerCommands.Tests.ps1](../../tests/unit/DockerCommands.Tests.ps1)

| ID | Target | Purpose | Inputs |
| --- | --- | --- | --- |
| TC-193a4da8 | Docker commands | includes stopped containers only on request |  |
| TC-b1f4edc3 | Docker commands | removes one named container without requesting force |  |
| TC-883c9796 | Docker commands | does not remove anything when the target list is empty |  |
| TC-af29f545 | Docker commands | skips destructive calls under WhatIf |  |

#### [DockerContainerCommands.Tests.ps1](../../tests/unit/DockerContainerCommands.Tests.ps1)

| ID | Target | Purpose | Inputs |
| --- | --- | --- | --- |
| TC-dfbe565f | Docker container commands | starts and stops the selected containers |  |
| TC-de11123d | Docker container commands | stops every running container with All, and does nothing when none run |  |
| TC-036f430f | Docker container commands | copies a file into a container and back |  |
| TC-7bb1e760 | Docker container commands | refuses a container name that docker could read as an option and a missing local file |  |
| TC-0dc3ad8c | Docker container commands | opens an interactive shell and follows logs from the end |  |
| TC-04eff5e6 | Docker container commands | changes nothing with WhatIf |  |

#### [GalleryInstallers.Tests.ps1](../../tests/unit/GalleryInstallers.Tests.ps1)

| ID | Target | Purpose | Inputs |
| --- | --- | --- | --- |
| TC-bd727f09 | gallery installers | uses the expected package in &lt;Installer&gt; | Installer=Install-WU7ZipPowerShellModule, PackageId=7Zip4Powershell<br>Installer=Install-WUPSScriptAnalyzer, PackageId=PSScriptAnalyzer<br>Installer=Install-WUPSWindowsUpdate, PackageId=PSWindowsUpdate |

#### [GoogleJapaneseInputSettings.Tests.ps1](../../tests/unit/GoogleJapaneseInputSettings.Tests.ps1)

| ID | Target | Purpose | Inputs |
| --- | --- | --- | --- |
| TC-b4bc86cc | Google Japanese Input configuration | keeps other fields and replaces the selected space width |  |
| TC-cfc3dc30 | Google Japanese Input configuration | rejects a truncated settings file |  |
| TC-a320ce70 | Google Japanese Input settings file writes | updates both settings, preserves other fields, and backs up changes |  |
| TC-853f02cb | Google Japanese Input settings file writes | chooses the MS-IME keymap by default |  |
| TC-88d60833 | Google Japanese Input settings file writes | changes no byte and creates no backup when &lt;Command&gt; runs with WhatIf | Command=Set-WUGoogleJapaneseInputHalfWidthSpace<br>Command=Set-WUGoogleJapaneseInputKeymap |
| TC-5b4daa18 | Google Japanese Input settings file writes | preserves a truncated file without creating a backup |  |

#### [InstallAndroidCli.Tests.ps1](../../tests/unit/InstallAndroidCli.Tests.ps1)

| ID | Target | Purpose | Inputs |
| --- | --- | --- | --- |
| TC-e4d4f1bc | Install-WUAndroidCli | installs and verifies the CLI when it is missing |  |
| TC-f9b79ae4 | Install-WUAndroidCli | reports when the CLI remains unavailable after refreshing the environment |  |
| TC-e85cb9b7 | Install-WUAndroidCli | leaves an available CLI unchanged |  |
| TC-d223e71a | Install-WUAndroidCli | does not install when WhatIf is specified |  |

#### [InstallAndroidComponent.Tests.ps1](../../tests/unit/InstallAndroidComponent.Tests.ps1)

| ID | Target | Purpose | Inputs |
| --- | --- | --- | --- |
| TC-9a3bd64b | Android component installation | installs the requested emulator version |  |
| TC-e7a89760 | Android component installation | does not install the emulator with WhatIf |  |

#### [InstallAndroidStudio.Tests.ps1](../../tests/unit/InstallAndroidStudio.Tests.ps1)

| ID | Target | Purpose | Inputs |
| --- | --- | --- | --- |
| TC-aa50724f | Install-WUAndroidStudio | requests the exact Android Studio package through WinGet |  |
| TC-8148d9f8 | Install-WUAndroidStudio | does not run WinGet when previewing installation |  |
| TC-977f4d35 | Install-WUAndroidStudio | reports an unsuccessful installation |  |

#### [InstallChatGpt.Tests.ps1](../../tests/unit/InstallChatGpt.Tests.ps1)

| ID | Target | Purpose | Inputs |
| --- | --- | --- | --- |
| TC-5e6ef06f | Install-WUChatGpt | delegates ChatGPT to the Microsoft Store source |  |
| TC-e51806eb | Install-WUChatGpt | does not invoke the native package manager when previewing ChatGPT installation |  |

#### [InstallChrome.Tests.ps1](../../tests/unit/InstallChrome.Tests.ps1)

| ID | Target | Purpose | Inputs |
| --- | --- | --- | --- |
| TC-5f722c0a | Install-WUChrome | installs Google Chrome and returns the package manager output |  |
| TC-4818bfee | Install-WUChrome | does not install any package when previewing installation |  |
| TC-f8781567 | Install-WUChrome | reports an unsuccessful installation |  |

#### [InstallClaudeCode.Tests.ps1](../../tests/unit/InstallClaudeCode.Tests.ps1)

| ID | Target | Purpose | Inputs |
| --- | --- | --- | --- |
| TC-29d286af | Install-WUClaudeCode | installs Claude Code and returns the package manager output |  |
| TC-6919a3f8 | Install-WUClaudeCode | does not install any package when previewing installation |  |
| TC-e0382d33 | Install-WUClaudeCode | reports an unsuccessful installation |  |

#### [InstallFlowLauncher.Tests.ps1](../../tests/unit/InstallFlowLauncher.Tests.ps1)

| ID | Target | Purpose | Inputs |
| --- | --- | --- | --- |
| TC-98877803 | Install-WUFlowLauncher | delegates to the exact package ID |  |
| TC-4df29541 | Install-WUFlowLauncher | forwards WhatIf and Confirm to the installer |  |

#### [InstallGit.Tests.ps1](../../tests/unit/InstallGit.Tests.ps1)

| ID | Target | Purpose | Inputs |
| --- | --- | --- | --- |
| TC-ca99f6a9 | Install-WUGit | does not install Git when the command is already available |  |
| TC-84efdc26 | Install-WUGit | installs Git and refreshes the current process when the command is missing |  |
| TC-070dec7a | Install-WUGit | does not install or refresh the process during WhatIf |  |
| TC-eaeaeea8 | Install-WUGit | reports when Git is still unavailable after installation |  |

#### [InstallGitHubCli.Tests.ps1](../../tests/unit/InstallGitHubCli.Tests.ps1)

| ID | Target | Purpose | Inputs |
| --- | --- | --- | --- |
| TC-0fdf7ef4 | Install-WUGitHubCli | installs GitHub CLI and returns the package manager output |  |
| TC-39008f53 | Install-WUGitHubCli | does not install any package when previewing installation |  |
| TC-a4046d6f | Install-WUGitHubCli | reports an unsuccessful installation |  |

#### [InstallNeeView.Tests.ps1](../../tests/unit/InstallNeeView.Tests.ps1)

| ID | Target | Purpose | Inputs |
| --- | --- | --- | --- |
| TC-c77c47f4 | Install-WUNeeView | delegates to the exact package ID |  |
| TC-6364703d | Install-WUNeeView | forwards WhatIf and Confirm to the installer |  |

#### [InstallNotoSansJp.Tests.ps1](../../tests/unit/InstallNotoSansJp.Tests.ps1)

| ID | Target | Purpose | Inputs |
| --- | --- | --- | --- |
| TC-63562145 | Install-WUNotoSansJp | installs the pinned font under the registry name of earlier versions |  |
| TC-f3525783 | Install-WUNotoSansJp | skips the installation under WhatIf |  |

#### [InstallWaifu2xExtensionGui.Tests.ps1](../../tests/unit/InstallWaifu2xExtensionGui.Tests.ps1)

| ID | Target | Purpose | Inputs |
| --- | --- | --- | --- |
| TC-4e8213fa | Install-WUWaifu2xExtensionGui | installs the full package and reuses the same release |  |
| TC-0fa7e760 | Install-WUWaifu2xExtensionGui | removes a corrupt download without publishing an installation |  |
| TC-975999cc | Install-WUWaifu2xExtensionGui | does not contact GitHub when previewing the installation |  |

#### [InstallWingetPackage.Tests.ps1](../../tests/unit/InstallWingetPackage.Tests.ps1)

| ID | Target | Purpose | Inputs |
| --- | --- | --- | --- |
| TC-644eca08 | Install-WUWingetPackage | installs an exact package and accepts both agreements |  |
| TC-cd0708f3 | Install-WUWingetPackage | passes a wrapper package override and version to WinGet |  |
| TC-737cb479 | Install-WUWingetPackage | does not install a package when previewing installation |  |
| TC-8f3e0348 | Install-WUWingetPackage | reports the exit code when winget fails |  |

#### [Installer.Tests.ps1](../../tests/unit/Installer.Tests.ps1)

| ID | Target | Purpose | Inputs |
| --- | --- | --- | --- |
| TC-01dd4d17 | PSWinUtil installer | installs the newest stable release package for the current user |  |
| TC-75c7a5dd | PSWinUtil installer | installs the newest preview when previews are requested |  |
| TC-a51d0dca | PSWinUtil installer | asks for previews when no stable release package exists |  |
| TC-5c63cb3c | PSWinUtil installer | replaces an installed copy of the same version when run again |  |
| TC-f06f81e0 | PSWinUtil installer | keeps the installed copy when the downloaded package does not match its digest |  |
| TC-d31a5a42 | PSWinUtil installer | rejects a package whose module version differs from the release |  |
| TC-b335c2d5 | PSWinUtil installer | rejects an invalid version before installing anything |  |
| TC-9ef03be1 | PSWinUtil installer | keeps the previous installation when it cannot be restored after a failed replacement |  |
| TC-bb027f9f | PSWinUtil installer execution policy warning | warns &lt;Expected&gt; for &lt;Name&gt; | 11 data sets |

#### [JapaneseFontInstallers.Tests.ps1](../../tests/unit/JapaneseFontInstallers.Tests.ps1)

| ID | Target | Purpose | Inputs |
| --- | --- | --- | --- |
| TC-7ff57e50 | Japanese font installers | selects both Japanese Noto Sans Mono weights |  |
| TC-524e691c | Japanese font installers | uses the Source Han Mono collection directly |  |
| TC-b6ad0dc8 | Japanese font installers | registers Noto Serif JP under its family name |  |
| TC-48d80262 | Japanese font installers | installs no font when &lt;Command&gt; runs with WhatIf | Command=Install-WUNotoSansJp<br>Command=Install-WUNotoSansMonoCjkJp<br>Command=Install-WUNotoSerifJp<br>Command=Install-WUSourceHanMono<br>Command=Install-WUMonaspace<br>Command=Install-WUCica<br>Command=Install-WUUdevGothic |
| TC-b5d04574 | Japanese font installers | selects the five Monaspace variable fonts |  |
| TC-f21a8b33 | Install-WUUserFontPackage | loads the font into the session, registers its path, and notifies apps |  |
| TC-039e8638 | Install-WUUserFontPackage | uses a given display name for the registry entry |  |
| TC-ab0fc878 | Install-WUUserFontPackage | unloads a loaded font before replacing its file |  |

#### [JavaExtraCaCertificate.Tests.ps1](../../tests/unit/JavaExtraCaCertificate.Tests.ps1)

| ID | Target | Purpose | Inputs |
| --- | --- | --- | --- |
| TC-a2d6e493 | Set-WUJavaExtraCaCertificate | imports into JAVA_HOME and configures JAVA_TOOL_OPTIONS in the requested scope |  |
| TC-0ecfd3dd | Set-WUJavaExtraCaCertificate | does not invoke keytool or update the environment in preview mode |  |

#### [KeyboardRemapping.Tests.ps1](../../tests/unit/KeyboardRemapping.Tests.ps1)

| ID | Target | Purpose | Inputs |
| --- | --- | --- | --- |
| TC-db2f9f7c | Keyboard mapping public behavior with a registry fake | encodes mappings in the Windows Scancode Map format and returns their state |  |
| TC-5e29439c | Keyboard mapping public behavior with a registry fake | updates a source without duplicates and removes only the selected mapping |  |
| TC-61c907a2 | Keyboard mapping public behavior with a registry fake | preserves stored mappings during previews |  |
| TC-0d9ea0a7 | Keyboard mapping public behavior with a registry fake | rejects malformed stored data and can remove it without parsing | Set when the tests run |
| TC-023290c5 | Keyboard mapping public behavior with a registry fake | rejects a stored value of the wrong registry type |  |

#### [NativeCommandResult.Tests.ps1](../../tests/unit/NativeCommandResult.Tests.ps1)

| ID | Target | Purpose | Inputs |
| --- | --- | --- | --- |
| TC-5d456982 | NativeCommandResult.ToDebugString | returns exit code and stderr before stdout as JSON |  |
| TC-97046190 | NativeCommandResult.ToDebugString | returns an empty message when no output was captured |  |
| TC-b595d942 | NativeCommandResult.ToDebugString | combines stderr and stdout without adding a newline before CRLF |  |

#### [NativeEncodingAndAndroid.Tests.ps1](../../tests/unit/NativeEncodingAndAndroid.Tests.ps1)

| ID | Target | Purpose | Inputs |
| --- | --- | --- | --- |
| TC-3e0c16ce | Set-WUNativeCommandEncoding | sets all native command encodings to UTF-8 |  |
| TC-baea1d65 | Set-WUNativeCommandEncoding | does not change encoding with WhatIf |  |
| TC-f7ceb665 | Set-WUProgressPreference | sets the session progress preference |  |
| TC-6b6da619 | Set-WUProgressPreference | does not change the progress preference with WhatIf |  |
| TC-88b72aeb | Set-WUProgressPreference | rejects a value that is not an action preference |  |
| TC-5525120d | ConvertTo-WUNativeCommandArgument | preserves an empty argument in Windows PowerShell |  |
| TC-cd9070c2 | ConvertTo-WUNativeCommandArgument | returns nonempty arguments unchanged |  |
| TC-6ead1be1 | ConvertTo-WUPSStringLiteral | uses single quotation marks by default |  |
| TC-16354721 | ConvertTo-WUPSStringLiteral | doubles embedded single quotation marks |  |
| TC-8e41a000 | ConvertTo-WUPSStringLiteral | represents an empty single-quoted string |  |
| TC-49e927c8 | ConvertTo-WUPSStringLiteral | escapes a double-quoted string without changing its value |  |
| TC-974d28c5 | ConvertTo-WUPSStringLiteral | represents an empty double-quoted string |  |
| TC-d36210c8 | ConvertTo-WUPSStringLiteral | converts an input array in order |  |
| TC-e405ae73 | ConvertTo-WUPSStringLiteral | accepts strings from the pipeline |  |
| TC-a7a3ccd8 | Android virtual devices | lists every local Android virtual device without starting a process |  |
| TC-23a6ea27 | Android virtual devices | returns no names when no virtual devices are registered |  |
| TC-e9ed9d15 | Android virtual devices | trims names and ignores blank lines |  |
| TC-abc33238 | Android virtual devices | requires emulator.exe on PATH when listing devices |  |
| TC-6c25085c | Android virtual devices | reports a list command failure without returning device names |  |
| TC-602468f1 | Android virtual devices | requires emulator.exe on PATH |  |
| TC-9b73ae9a | Android virtual devices | reports a list command failure |  |
| TC-576095c3 | Android virtual devices | requires at least one Android virtual device |  |
| TC-4f079567 | Android virtual devices | starts every Android virtual device by default |  |
| TC-be172a18 | Android virtual devices | starts the selected Android virtual device |  |
| TC-99255352 | Android virtual devices | rejects an unknown Android virtual device name |  |
| TC-a2afb1b0 | Android virtual devices | rejects an unknown Name with an explicit Port before checking port availability |  |
| TC-35110030 | Android virtual devices | quotes valid AVD names that contain spaces and parentheses |  |
| TC-5ef77b61 | Android virtual devices | does not start a process with WhatIf |  |
| TC-953986a0 | Android virtual devices | returns the first emulator port as an integer when adb reports no emulators |  |
| TC-3207f729 | Android virtual devices | ignores non-emulator devices and skips occupied ports regardless of device state |  |
| TC-c724cf80 | Android virtual devices | uses the first gap instead of the port after the highest occupied port |  |
| TC-b1c49650 | Android virtual devices | ignores adb serials outside the supported even console port range |  |
| TC-4fee6286 | Android virtual devices | excludes a console port when &lt;Address&gt; port &lt;UnavailablePort&gt; cannot be bound | Set when the tests run |
| TC-dcdfeddb | Android virtual devices | does not assign the highest console port when its adjacent adb port cannot be bound |  |
| TC-cb83e396 | Android virtual devices | can select the last supported console port |  |
| TC-df3ca054 | Android virtual devices | reports exhaustion without starting a process |  |
| TC-a70c891b | Android virtual devices | requires adb.exe for port selection and startup even with NoWait |  |
| TC-be11adfe | Android virtual devices | reports adb devices failures without allocating a port or starting a process |  |
| TC-fb7ec3ce | Android virtual devices | starts on an explicit port and waits for its exact serial |  |
| TC-3d66e290 | Android virtual devices | rejects invalid console port &lt;Port&gt; | Port=5553<br>Port=5555<br>Port=5683<br>Port=0 |
| TC-bfa8b042 | Android virtual devices | requires Name with Port even when there is only one local AVD |  |
| TC-29df1aa2 | Android virtual devices | requires exactly one Name when Port is specified |  |
| TC-bf45fc13 | Android virtual devices | starts an arbitrary subset of virtual devices in the requested order |  |
| TC-ca0f154d | Android virtual devices | rejects a duplicate Name before checking port availability |  |
| TC-d697bd88 | Android virtual devices | rejects a specified port already reported as &lt;State&gt; | State=device<br>State=offline<br>State=unauthorized |
| TC-2c4366b8 | Android virtual devices | automatically skips ports already reported by adb |  |
| TC-1a77a786 | Android virtual devices | assigns distinct ports to all AVDs with NoWait before adb registers them |  |
| TC-bbfff84e | Android virtual devices | does not wait for a named device with NoWait |  |
| TC-c6ea3e58 | Android virtual devices | handles native adb devices stderr under Windows PowerShell ErrorAction Stop |  |
| TC-7b620513 | Android virtual devices | keeps every launched emulator running when adb waiting fails |  |
| TC-34b34483 | Android virtual devices | keeps an earlier emulator running when a later launch fails |  |
| TC-1dce0d61 | Android virtual devices | collects port availability once when selecting three ports |  |
| TC-321740ab | Android virtual devices | maps and deduplicates adb and TCP port pairs |  |
| TC-c4c8f9cf | Android virtual devices | returns ordered Boolean results for a port array |  |
| TC-d7011e9e | Android virtual devices | uses one availability observation for all pipeline inputs |  |
| TC-52069c8c | Android virtual devices | rejects invalid ports inside a direct input array | InvalidPort=5553<br>InvalidPort=5555<br>InvalidPort=5683 |
| TC-c24cb061 | Android virtual devices | rejects an invalid pipeline port |  |
| TC-1e20a4cb | Android virtual devices | selects one or several distinct ports in ascending order |  |
| TC-5c1a84d2 | Android virtual devices | rejects invalid requested counts before discovering ports | Count=0<br>Count=65 |
| TC-3b15665a | Android virtual devices | does not return partial ports or start devices when too few ports remain |  |
| TC-7747308a | Android virtual devices | launches all three devices once before passing the whole group to the waiter |  |
| TC-9a1601ef | Android virtual devices | does not invoke the waiter with NoWait or WhatIf |  |
| TC-06c6ccfd | Android virtual devices | completes current AVD names with case-insensitive prefix filtering |  |
| TC-b2d6d2cb | Android virtual devices | returns every AVD name when completing an empty Name |  |
| TC-5d576e24 | Android virtual devices | does not leak an emulator listing failure from the argument completer |  |
| TC-f4e38502 | Wait-WUAndroidEmulator | starts every adb waiter before monitoring and does not query boot completion |  |
| TC-dfaf3522 | Wait-WUAndroidEmulator | reports an emulator process that exits without stopping the emulator or adb waiter |  |
| TC-a5ad7228 | Wait-WUAndroidEmulator | stops and joins only unfinished adb waiters when the group times out |  |

#### [NetworkAndIme.Tests.ps1](../../tests/unit/NetworkAndIme.Tests.ps1)

| ID | Target | Purpose | Inputs |
| --- | --- | --- | --- |
| TC-30e51e89 | Windows network commands | returns an available TCP port |  |
| TC-c2532e55 | Windows network commands | uses the selected public IP service |  |
| TC-087479a2 | Windows network commands | does not launch netsh under WhatIf |  |
| TC-01a164a5 | Google Japanese Input registration | updates an existing normalized Japanese entry only once |  |

#### [NetworkSettings.Tests.ps1](../../tests/unit/NetworkSettings.Tests.ps1)

| ID | Target | Purpose | Inputs |
| --- | --- | --- | --- |
| TC-9d706714 | Set-WUStaticIPAddress | assigns an IPv4 address with prefix length &lt;PrefixLength&gt; | PrefixLength=1<br>PrefixLength=24<br>PrefixLength=32 |
| TC-adfce361 | Set-WUStaticIPAddress | rejects prefix length &lt;PrefixLength&gt; | PrefixLength=0<br>PrefixLength=33 |
| TC-27e8823d | Set-WUStaticIPAddress | rejects an IPv6 &lt;Parameter&gt; | Address=fd00::20, Gateway=$null, Parameter=address<br>Address=192.168.10.20, Gateway=fd00::1, Parameter=gateway |
| TC-f3454125 | Set-WUStaticIPAddress | assigns no address with WhatIf |  |
| TC-0bda3936 | Set-WUGoogleDns | replaces the &lt;AddressFamily&gt; servers with Google Public DNS and reports the previous ones | AddressFamily=IPv4, Expected=@(8.8.8.8, 8.8.4.4), Previous=192.168.10.1<br>AddressFamily=IPv6, Expected=@(2001:4860:4860::8888, 2001:4860:4860::8844), Previous=fd00::1 |
| TC-54c6fed8 | Set-WUGoogleDns | keeps the servers with WhatIf |  |
| TC-63b0b59b | Set-WUHostName | renames the computer |  |
| TC-ded3b84e | Set-WUHostName | keeps the name with WhatIf |  |

#### [NewAndroidEmulator.Tests.ps1](../../tests/unit/NewAndroidEmulator.Tests.ps1)

| ID | Target | Purpose | Inputs |
| --- | --- | --- | --- |
| TC-8aa46c5c | Android AVD selection and errors | selects the newest standard Pixel and matching stable API numerically |  |
| TC-4f4eae9d | Android AVD selection and errors | pins the image package version independently of the API and allows a downgrade |  |
| TC-a93fb6b5 | Android AVD selection and errors | continues after the observed Windows CLI exit code |  |
| TC-a67f14e4 | Android AVD selection and errors | rejects other SDK installation exit codes | ExitCode=1<br>ExitCode=23 |
| TC-4f52c996 | Android AVD selection and errors | rejects a package version that exists only for a different API before installation |  |
| TC-f8d463d7 | Android AVD selection and errors | lists creation profile IDs separately from existing AVD names |  |
| TC-378c7825 | Android AVD selection and errors | lists stable system images with their package coordinates |  |
| TC-3ab47d91 | Android AVD selection and errors | returns no profile IDs for an empty catalog |  |
| TC-e434f085 | Android AVD selection and errors | requires avdmanager on PATH to list creation profiles |  |
| TC-945a9e76 | Android AVD selection and errors | honors explicit device, API, tag, ABI and name |  |
| TC-3f97797a | Android AVD selection and errors | rejects an unavailable API for the selected image variant |  |
| TC-78f28c26 | Android AVD selection and errors | rejects an unknown device |  |
| TC-70f330ba | Android AVD selection and errors | reports an empty device catalog without inventing a profile |  |
| TC-cacd135f | Android AVD selection and errors | reports an empty stable system image catalog |  |
| TC-3021d874 | Android AVD selection and errors | preserves an existing AVD by default |  |
| TC-735bd940 | Android AVD selection and errors | replaces the existing device configuration only when Force is supplied |  |
| TC-0f674a80 | Android AVD selection and errors | preserves Android SDK environment variables after creation |  |
| TC-4185167c | Android AVD selection and errors | reads available state before previewing changes with WhatIf |  |

#### [PSScript.Tests.ps1](../../tests/unit/PSScript.Tests.ps1)

| ID | Target | Purpose | Inputs |
| --- | --- | --- | --- |
| TC-4218b000 | Test-WUPSScript | returns true for valid script text |  |
| TC-31a91553 | Test-WUPSScript | returns false for invalid script text |  |
| TC-87299ff7 | Test-WUPSScript | returns parser details when requested |  |
| TC-25932f39 | Assert-WUPSScript | produces no output for valid syntax |  |
| TC-1a8aef39 | Assert-WUPSScript | reports parser errors for invalid syntax |  |

#### [PathEnvironment.Tests.ps1](../../tests/unit/PathEnvironment.Tests.ps1)

| ID | Target | Purpose | Inputs |
| --- | --- | --- | --- |
| TC-f547f2f0 | Compare-WUPath | normalizes Windows path spelling without changing the input |  |
| TC-4545230c | Compare-WUPath | does not use process-only variables for &lt;Scope&gt; scope | Scope=User<br>Scope=Machine |
| TC-5cea310d | Compare-WUPath | uses the current user environment block for User scope |  |
| TC-fde997ac | Compare-WUPath | expands a user environment reference when the resulting path exceeds the initial buffer |  |
| TC-be0a09c6 | Compare-WUPath | does not make an unresolved variable relative to the current directory |  |
| TC-aecfce9f | Compare-WUPath | does not make relative paths absolute during comparison |  |
| TC-878fcc23 | Compare-WUPath | does not collapse unresolved variables in fully qualified paths |  |
| TC-d5fb7567 | Compare-WUPath | keeps a fully qualified root distinct from its incomplete spelling |  |

#### [QueryAndSdkComponentCommands.Tests.ps1](../../tests/unit/QueryAndSdkComponentCommands.Tests.ps1)

| ID | Target | Purpose | Inputs |
| --- | --- | --- | --- |
| TC-b6359b95 | Machine and account queries | returns the computer name |  |
| TC-e77bc6b1 | Machine and account queries | returns only USB disks |  |
| TC-5d8d1d15 | Machine and account queries | returns the stored Microsoft account names, or nothing without the key |  |
| TC-e0ffce47 | Machine and account queries | returns the JFrog CLI configuration text |  |
| TC-c31b32e1 | Machine and account queries | returns &lt;Tool&gt; versions from its WinGet package, or the newest one with Latest | Command=Get-WUGoVersion, PackageId=GoLang.Go, Tool=Go<br>Command=Get-WUNodeJsVersion, PackageId=OpenJS.NodeJS.LTS, Tool=Node.js |
| TC-4f918f36 | Android SDK directory and components | uses &lt;Source&gt; as the SDK directory | Expected=C:\\Sdk\\Home, Root=C:\\Sdk\\Root, SdkHome=C:\\Sdk\\Home, Source=ANDROID_HOME<br>Expected=C:\\Sdk\\Root, Root=C:\\Sdk\\Root, SdkHome=$null, Source=ANDROID_SDK_ROOT<br>Expected=C:\\Users\\Example\\AppData\\Local\\Android\\Sdk, Root=$null, SdkHome=$null, Source=the standard location |
| TC-65d91e0c | Android SDK directory and components | installs &lt;Package&gt; only when &lt;Marker&gt; is missing | Command=Install-WUAndroidBuildTool, Marker=build-tools\\36.0.0\\aapt2.exe, Package=build-tools/36.0.0, Parameters=Hashtable<br>Command=Install-WUAndroidCommandLineTool, Marker=cmdline-tools\\latest\\bin\\sdkmanager.bat, Package=cmdline-tools/latest, Parameters=Hashtable<br>Command=Install-WUAndroidCommandLineTool, Marker=cmdline-tools\\19.0\\bin\\sdkmanager.bat, Package=cmdline-tools/19.0, Parameters=Hashtable<br>Command=Install-WUAndroidPlatformTool, Marker=platform-tools\\adb.exe, Package=platform-tools, Parameters=Hashtable |
| TC-67be1e46 | Android SDK directory and components | reinstalls a requested Platform Tools version even when adb is present |  |
| TC-e62a0e69 | Android SDK directory and components | rejects a version that is not &lt;Expected&gt; | Command=Install-WUAndroidBuildTool, Expected=major.minor.patch, Version=36<br>Command=Install-WUAndroidCommandLineTool, Expected=latest or major.minor, Version=19.0.1<br>Command=Install-WUAndroidPlatformTool, Expected=major.minor.patch, Version=latest |
| TC-420c674d | Android log and Git Credential Manager commands | streams the log of the selected device |  |
| TC-9e883a82 | Android log and Git Credential Manager commands | configures Git Credential Manager, and does nothing with WhatIf |  |

#### [RegistrySetting.Tests.ps1](../../tests/unit/RegistrySetting.Tests.ps1)

| ID | Target | Purpose | Inputs |
| --- | --- | --- | --- |
| TC-ad9b69cc | Get-WURegistrySetting | uses the User target before the Machine target with Auto |  |
| TC-343aa585 | Get-WURegistrySetting | uses the Machine target when Machine is selected |  |
| TC-5298293d | Get-WURegistrySetting | gets state independently from multiple scopes |  |
| TC-721384fc | Get-WURegistrySetting | rejects Auto combined with an explicit scope |  |
| TC-e743c731 | Get-WURegistrySetting | returns a Remove option before NotConfigured |  |
| TC-3104372a | Get-WURegistrySetting | returns NotConfigured when all properties are missing and no option matches |  |
| TC-fe449233 | Get-WURegistrySetting | returns Mixed when property values do not match one option |  |

#### [SpecializedInstallers.Tests.ps1](../../tests/unit/SpecializedInstallers.Tests.ps1)

| ID | Target | Purpose | Inputs |
| --- | --- | --- | --- |
| TC-3670d007 | Specialized Windows installers | selects the current LINE Desktop Store product |  |
| TC-015ed0f3 | Specialized Windows installers | skips the NVIDIA download under WhatIf |  |

#### [SplitNewLine.Tests.ps1](../../tests/unit/SplitNewLine.Tests.ps1)

| ID | Target | Purpose | Inputs |
| --- | --- | --- | --- |
| TC-fbce6bef | Split-WUNewLine | splits both Windows and Unix command output from the pipeline |  |
| TC-4204d245 | Split-WUNewLine | preserves blank lines and the final empty line |  |

#### [SshAndAdmin.Tests.ps1](../../tests/unit/SshAndAdmin.Tests.ps1)

| ID | Target | Purpose | Inputs |
| --- | --- | --- | --- |
| TC-42bb033a | New-WUSshKey | does not create a key with WhatIf |  |
| TC-06d03854 | New-WUSshKey | requires Force when a key file exists |  |
| TC-64ba4ec6 | New-WUSshKey | preserves existing keys when ssh-keygen is unavailable |  |
| TC-ab62224a | New-WUSshKey | passes the selected arguments to ssh-keygen |  |
| TC-742771fa | New-WUSshKey | preserves empty comment and passphrase arguments |  |
| TC-03e89a8c | New-WUSshKey | reports ssh-keygen failures |  |
| TC-ff098388 | Edit-WUSshKey | does not edit a key with WhatIf |  |
| TC-d75b8b9a | Edit-WUSshKey | uses the comment edit arguments |  |
| TC-5e7085a3 | Edit-WUSshKey | preserves empty passphrase arguments |  |
| TC-d39044c4 | Edit-WUSshKey | preserves an empty comment argument |  |
| TC-811c449b | Edit-WUSshKey | uses LiteralPath without wildcard interpretation |  |
| TC-b3c9c726 | Start-WUPSScriptAsAdmin | builds an encoded elevated script invocation |  |
| TC-d2fd95bd | Start-WUPSScriptAsAdmin | does not start a process with WhatIf |  |
| TC-2f26b29d | Start-WUPSScriptAsAdmin | rejects a non-ps1 file |  |
| TC-87f43da3 | Start-WUPSScriptAsAdmin | uses LiteralPath without wildcard interpretation |  |

#### [StartupEntry.Tests.ps1](../../tests/unit/StartupEntry.Tests.ps1)

| ID | Target | Purpose | Inputs |
| --- | --- | --- | --- |
| TC-e0a24acc | Get-WUStartupEntry | gets all named entries from both scopes |  |
| TC-d04f1b51 | Get-WUStartupEntry | filters by registry name and scope without case differences |  |
| TC-4db881e2 | Get-WUStartupEntry | gets entries from multiple explicitly selected scopes |  |
| TC-6ad3ab25 | Get-WUStartupEntry | returns no output for a missing Run key |  |

#### [SystemArchitecture.Tests.ps1](../../tests/unit/SystemArchitecture.Tests.ps1)

| ID | Target | Purpose | Inputs |
| --- | --- | --- | --- |
| TC-3ce8ea20 | Get-SystemArchitecture | returns Arm64 when the environment reports Arm64 |  |
| TC-c7e9a781 | Get-SystemArchitecture | returns the current operating system architecture |  |
| TC-2b282ec4 | Format-FlutterSystemArchitectureString | formats supported system architectures for Flutter |  |
| TC-bfcb949c | Format-FlutterSystemArchitectureString | rejects an unsupported system architecture |  |

#### [ToolConfiguration.Tests.ps1](../../tests/unit/ToolConfiguration.Tests.ps1)

| ID | Target | Purpose | Inputs |
| --- | --- | --- | --- |
| TC-d0e3e6e4 | Developer tool configuration | exports Chrome data for an exact email match |  |
| TC-c2117980 | Developer tool configuration | writes an SSH configuration before an existing wildcard host |  |
| TC-c154923f | Developer tool configuration | honors a managed host before global defaults with real OpenSSH |  |
| TC-8d526fb4 | Developer tool configuration | skips SSH writes under WhatIf |  |

#### [Update-WUProcessEnvironment.Tests.ps1](../../tests/unit/Update-WUProcessEnvironment.Tests.ps1)

| ID | Target | Purpose | Inputs |
| --- | --- | --- | --- |
| TC-c5bc93dd | Update-WUProcessEnvironment | supports WhatIf and Confirm |  |
| TC-3b74640c | Update-WUProcessEnvironment | does not update the current process with WhatIf |  |

#### [UriAndRandom.Tests.ps1](../../tests/unit/UriAndRandom.Tests.ps1)

| ID | Target | Purpose | Inputs |
| --- | --- | --- | --- |
| TC-5d54be18 | Join-WUUri | uses System.Uri to resolve relative segments |  |
| TC-8e4a98cb | Join-WUUri | rejects a relative base URI |  |
| TC-a468941f | Convert-WUUri | removes only the selected URI components |  |
| TC-e14dac39 | Convert-WUUri | requires a conversion option |  |
| TC-e28f145f | New-WURandomString | supports the minimum requested length |  |
| TC-5ae6d8f5 | New-WURandomString | returns the requested length and character set |  |
| TC-f501487a | New-WURandomString | rejects a zero length |  |

#### [UsbDisk.Tests.ps1](../../tests/unit/UsbDisk.Tests.ps1)

| ID | Target | Purpose | Inputs |
| --- | --- | --- | --- |
| TC-b7853e1d | Repair-WUUsbDisk | brings an offline read-only USB disk online and makes it writable |  |
| TC-ec87d801 | Repair-WUUsbDisk | brings an offline partition online and assigns a drive letter only to the data partition |  |
| TC-c4997e70 | Repair-WUUsbDisk | repairs only USB disks when no disk number is specified |  |
| TC-619a11d6 | Repair-WUUsbDisk | accepts disks from the pipeline by their number |  |
| TC-f395c3ad | Repair-WUUsbDisk | rejects a disk that is not connected through USB |  |
| TC-38fee7be | Repair-WUUsbDisk | changes nothing when previewing the repair |  |
| TC-19e6353b | Format-WUUsbDisk | formats the disk as FAT32 on MBR by default |  |
| TC-bc5bf84a | Format-WUUsbDisk | passes the requested file system, partition style, drive letter, and label |  |
| TC-acf2caeb | Format-WUUsbDisk | returns the formatted volume only when requested |  |
| TC-f0c0ce62 | Format-WUUsbDisk | rejects a disk that is not connected through USB |  |
| TC-9dd1b6b5 | Format-WUUsbDisk | formats the only connected USB disk when no disk number is specified |  |
| TC-bb2007ce | Format-WUUsbDisk | formats nothing when no disk number is specified and several USB disks are connected |  |
| TC-892e81f7 | Format-WUUsbDisk | fails when no disk number is specified and no USB disk is connected |  |
| TC-792ab994 | Format-WUUsbDisk | rejects the disk that contains the running Windows installation |  |
| TC-0239e99d | Format-WUUsbDisk | erases nothing when previewing the format |  |
| TC-a6807835 | Initialize-WUUsbDiskVolume | erases a partitioned disk and limits a FAT32 partition to 32000 MB |  |
| TC-6fa984d6 | Initialize-WUUsbDiskVolume | initializes an empty disk with the requested style, drive letter, and label |  |
| TC-4af80d50 | Initialize-WUUsbDiskVolume | fails without formatting when Windows assigns no drive letter |  |
| TC-42a83498 | New-WUBootableUsbDisk | formats the disk as FAT32 with the ISO label and copies the ISO content |  |
| TC-2889175b | New-WUBootableUsbDisk | writes to the only connected USB disk when no disk number is specified |  |
| TC-8d5878c9 | New-WUBootableUsbDisk | mounts nothing when no disk number is specified and several USB disks are connected |  |
| TC-7f78922f | New-WUBootableUsbDisk | returns the written volume when requested |  |
| TC-6342d65c | New-WUBootableUsbDisk | keeps the disk and dismounts the image when the ISO has no UEFI boot loader |  |
| TC-3f983ac5 | New-WUBootableUsbDisk | dismounts the image when copying fails |  |
| TC-463aaef8 | New-WUBootableUsbDisk | rejects a file that is not an ISO image |  |
| TC-362f4bb7 | New-WUBootableUsbDisk | rejects a disk that is not connected through USB |  |
| TC-d16d10b1 | New-WUBootableUsbDisk | mounts and erases nothing when previewing the write |  |
| TC-b4176d90 | Assert-WUIsoContent | accepts an oversized Windows image because it is split while copying |  |
| TC-ccf9221b | Assert-WUIsoContent | rejects any other file that FAT32 cannot store |  |
| TC-9fa45869 | Assert-WUIsoContent | rejects content that does not fit on the USB disk |  |
| TC-4fe93437 | Copy-WUIsoContent | copies files and directories with their relative paths |  |
| TC-793ac9dc | Copy-WUIsoContent | splits a file that FAT32 cannot store instead of copying it |  |

#### [UsbDiskImage.Tests.ps1](../../tests/unit/UsbDiskImage.Tests.ps1)

| ID | Target | Purpose | Inputs |
| --- | --- | --- | --- |
| TC-f2ed07eb | Writing a raw USB disk image | does not look up or write to a USB disk under WhatIf |  |
| TC-13cd93fa | Writing a raw USB disk image | stops before opening the disk when its serial does not match |  |

#### [UserDataRemoval.Tests.ps1](../../tests/unit/UserDataRemoval.Tests.ps1)

| ID | Target | Purpose | Inputs |
| --- | --- | --- | --- |
| TC-d4803886 | Remove-WUVisualStudioCodeUserData | removes only the &lt;Product&gt; user data | Insiders=$false, Other=Code - Insiders, Product=Code<br>Insiders=$true, Other=Code, Product=Code - Insiders |
| TC-e463b5d1 | Remove-WUVisualStudioCodeUserData | keeps the user data while VS Code is running |  |
| TC-0cdbf148 | Remove-WUVisualStudioCodeUserData | refuses a directory link and keeps the linked directory |  |
| TC-38ab059e | Remove-WUVisualStudioCodeUserData | succeeds without user data |  |
| TC-d38da0ad | Remove-WUVisualStudioCodeUserData | removes nothing with WhatIf |  |
| TC-29f4df11 | Remove-WUAndroidEmulator | deletes a virtual device that is not running |  |
| TC-ee082ad5 | Remove-WUAndroidEmulator | keeps a virtual device that an emulator is running |  |
| TC-7ab1479b | Remove-WUAndroidEmulator | rejects a name that avdmanager could read as an option |  |
| TC-0e32bba4 | Remove-WUAndroidEmulator | deletes nothing with WhatIf |  |
| TC-ba88bfe5 | Import-WUCertificateAuthority | refuses &lt;Case&gt; without changing the trusted root store | Set when the tests run |
| TC-5f4befd3 | Import-WUCertificateAuthority | imports nothing with WhatIf |  |

#### [Windows11Settings.Tests.ps1](../../tests/unit/Windows11Settings.Tests.ps1)

| ID | Target | Purpose | Inputs |
| --- | --- | --- | --- |
| TC-edf179c4 | Set-WUJapaneseKeyboardLayout | configures the Japanese IME for a &lt;Layout&gt; physical keyboard | Identifier=PCAT_101KEY, LayerDriver=kbd101.dll, Layout=US, LayoutFile=KBDUS.DLL, Subtype=0<br>Identifier=PCAT_106KEY, LayerDriver=kbd106.dll, Layout=Japanese, LayoutFile=KBDJPN.DLL, Subtype=2 |
| TC-1f090191 | Set-WUJapaneseKeyboardLayout | preserves registry values and languages when previewing a layout change |  |

#### [WindowsAutoLogon.Tests.ps1](../../tests/unit/WindowsAutoLogon.Tests.ps1)

| ID | Target | Purpose | Inputs |
| --- | --- | --- | --- |
| TC-1e7bd6af | Windows auto logon configuration | returns enabled account information without reading or exposing a password |  |
| TC-f4939c67 | Windows auto logon configuration | returns a disabled state when account values are absent |  |
| TC-630e1494 | Windows auto logon configuration | enables auto logon for the selected account with a secure credential |  |
| TC-90b5d694 | Windows auto logon configuration | removes a stale domain when enabling a local account |  |
| TC-265bb306 | Windows auto logon configuration | preserves account information and credentials when previewing enablement |  |
| TC-2e3ab059 | Windows auto logon configuration | returns the resulting account state without a password when enabling with PassThru |  |
| TC-92ff5f3f | Windows auto logon configuration | disables auto logon and removes its account and credential |  |
| TC-e66b5ed7 | Windows auto logon configuration | preserves account information and credentials when previewing disablement |  |
| TC-0887c16d | Windows auto logon configuration | returns the resulting disabled state without a password when disabling with PassThru |  |
| TC-f69cf0ba | Set-WUAutoLogonPassword | does not load or call the Windows LSA API with WhatIf |  |

#### [WindowsPreferenceSettings.Tests.ps1](../../tests/unit/WindowsPreferenceSettings.Tests.ps1)

| ID | Target | Purpose | Inputs |
| --- | --- | --- | --- |
| TC-c265dc5d | Windows preference settings &gt; Set-WUKeyboardRepeat | stores delay &lt;Delay&gt; and speed &lt;Speed&gt; | Delay=0, Speed=0<br>Delay=3, Speed=31 |
| TC-3077e733 | Windows preference settings &gt; Set-WUKeyboardRepeat | rejects delay &lt;Delay&gt; and speed &lt;Speed&gt; | Delay=4, Speed=0<br>Delay=0, Speed=32 |
| TC-73420fa8 | Windows preference settings &gt; Set-WUPointerSpeed | stores mouse speed &lt;Speed&gt; | Speed=1<br>Speed=20 |
| TC-44acba6f | Windows preference settings &gt; Set-WUPointerSpeed | stores the Precision Touchpad speed in the user registry |  |
| TC-003f35c4 | Windows preference settings &gt; Set-WUPointerSpeed | rejects speed &lt;Speed&gt; | Speed=0<br>Speed=21 |
| TC-1333a6dc | Windows preference settings &gt; Set-WUWheelScrollLines | stores &lt;Lines&gt; lines | Lines=0<br>Lines=100 |
| TC-c31f9cde | Windows preference settings &gt; Set-WUWheelScrollLines | rejects 101 lines |  |
| TC-0b6eb7d8 | Windows preference settings | stores client-area animation &lt;Enabled&gt; as &lt;Expected&gt; | Enabled=$true, Expected=1<br>Enabled=$false, Expected=0 |
| TC-0380168f | Windows preference settings | stores &lt;Name&gt; = &lt;Expected&gt; when &lt;Command&gt; runs with &lt;Value&gt; | Command=Set-WUExplorerFileExtensions, Expected=0, Name=HideFileExt, Value=$true<br>Command=Set-WUExplorerFileExtensions, Expected=1, Name=HideFileExt, Value=$false<br>Command=Set-WUExplorerHiddenFiles, Expected=1, Name=Hidden, Value=$true<br>Command=Set-WUExplorerHiddenFiles, Expected=2, Name=Hidden, Value=$false |
| TC-65244a2e | Windows preference settings | turns off the inactivity lock policy |  |
| TC-d0a0c17c | Windows preference settings | schedules automatic Windows Update installation |  |
| TC-9e7fa3bc | Windows preference settings &gt; Enable-WUSleep | sets the sleep timeout for &lt;PowerSource&gt; to &lt;Minutes&gt; minutes | Expected=@(standby-timeout-ac), Minutes=1, PowerSource=AC<br>Expected=@(standby-timeout-dc), Minutes=1440, PowerSource=Battery<br>Expected=@(standby-timeout-ac, standby-timeout-dc), Minutes=30, PowerSource=Both |
| TC-f4e0cabf | Windows preference settings &gt; Enable-WUSleep | rejects &lt;Minutes&gt; minutes | Minutes=0<br>Minutes=1441 |
| TC-360f3e27 | Windows preference settings | changes nothing when &lt;Command&gt; runs with WhatIf | Command=Set-WUKeyboardRepeat, Parameters=Hashtable<br>Command=Set-WUPointerSpeed, Parameters=Hashtable<br>Command=Set-WUPointerSpeed, Parameters=Hashtable<br>Command=Set-WUWheelScrollLines, Parameters=Hashtable<br>Command=Set-WUWindowsAnimation, Parameters=Hashtable<br>Command=Set-WUExplorerFileExtensions, Parameters=Hashtable<br>Command=Set-WUExplorerHiddenFiles, Parameters=Hashtable<br>Command=Disable-WUAutomaticLock, Parameters=Hashtable<br>Command=Enable-WUAutomaticUpdate, Parameters=Hashtable<br>Command=Enable-WUSleep, Parameters=Hashtable |

#### [WindowsUpdateCommands.Tests.ps1](../../tests/unit/WindowsUpdateCommands.Tests.ps1)

| ID | Target | Purpose | Inputs |
| --- | --- | --- | --- |
| TC-2d2d4ac1 | Windows Update commands | reports &lt;Expected&gt; when &lt;Available&gt; updates are available | Available=feature, Expected=$true<br>Available=only quality, Expected=$false |
| TC-572850ea | Windows Update commands | places each exclusive update in its own batch without reordering |  |
| TC-fa8d2859 | Windows Update commands | does not search or install updates under WhatIf |  |
| TC-053aaa96 | USB file system read-only checks | uses a read-only check for &lt;FileSystem&gt; | FileSystem=FAT32<br>FileSystem=exFAT |

#### [WingetInstallers.Tests.ps1](../../tests/unit/WingetInstallers.Tests.ps1)

| ID | Target | Purpose | Inputs |
| --- | --- | --- | --- |
| TC-47b7ceda | WinGet package installers | installs &lt;PackageId&gt; with &lt;Installer&gt; | Set when the tests run |
| TC-64b014a5 | WinGet package installers | installs another release of the package with &lt;Installer&gt; -&lt;IdParameter&gt; | Set when the tests run |
| TC-7fcc3f42 | WinGet package installers | installs nothing when &lt;Installer&gt; runs with WhatIf | Set when the tests run |

### Integration tests

#### [AndroidScreenshot.Tests.ps1](../../tests/integration/AndroidScreenshot.Tests.ps1)

| ID | Target | Purpose | Inputs |
| --- | --- | --- | --- |
| TC-5dfd72d7 | Android screenshots | saves the exact bytes of a screenshot and refuses to replace a file without Force |  |
| TC-63296ea0 | Android screenshots | leaves no file when the device returns no image |  |
| TC-772554b7 | Android screenshots | saves the requested number of screenshots |  |
| TC-66b9da4f | Android screenshots | saves nothing with WhatIf |  |

#### [ArchiveExtraction.Tests.ps1](../../tests/integration/ArchiveExtraction.Tests.ps1)

| ID | Target | Purpose | Inputs |
| --- | --- | --- | --- |
| TC-333d1fa8 | Archive extraction with tar | extracts a complete tar archive and supports selecting a single entry |  |

#### [BrowserAndEditorProfiles.Tests.ps1](../../tests/integration/BrowserAndEditorProfiles.Tests.ps1)

| ID | Target | Purpose | Inputs |
| --- | --- | --- | --- |
| TC-a784d911 | Chrome profiles | reads the signed-in address from &lt;Source&gt; | Expected=person@example.com, Profile=Default, Source=the account list<br>Expected=Work@Example.com, Profile=Profile 2, Source=the sync user name |
| TC-6028958f | Chrome profiles | returns nothing for a profile without a valid address |  |
| TC-b5d2dc5a | Chrome profiles | finds only user profiles signed in with the address, ignoring letter case |  |
| TC-37248fd6 | Chrome profiles | exports the &lt;File&gt; file and refuses to replace an existing export without Force | Command=Export-WUChromeBookmark, File=Bookmarks<br>Command=Export-WUChromePreference, File=Preferences |
| TC-90f104a3 | Get-WUVisualStudioCodeExtension | lists &lt;Edition&gt; extensions &lt;Detail&gt; | Detail=by name, Edition=stable, Expected=@(stable.one, stable.two), Parameters=Hashtable<br>Detail=with versions, Edition=stable, Expected=@(stable.one@1.2.3, stable.two@4.5.6), Parameters=Hashtable<br>Detail=by name, Edition=Insiders, Expected=@(insiders.one, insiders.two), Parameters=Hashtable |
| TC-db66f114 | New-WUTimestampDirectory | creates directories named by local time that sort in creation order |  |
| TC-21121eaa | New-WUTimestampDirectory | creates nothing with WhatIf |  |
| TC-a8e0db6e | Test-WUArchive | reports &lt;Expected&gt; for &lt;Case&gt; | Case=a valid archive, Expected=$true, File=Valid<br>Case=a damaged archive, Expected=$false, File=Broken |
| TC-81d09dc5 | Test-WUArchive | refuses a directory |  |

#### [ContentCommandBehavior.Tests.ps1](../../tests/integration/ContentCommandBehavior.Tests.ps1)

| ID | Target | Purpose | Inputs |
| --- | --- | --- | --- |
| TC-4198f4ce | Content command precedence | uses the PSWinUtil functions before the built-in cmdlets |  |
| TC-8fb441a1 | Content command precedence | keeps the original content cmdlet parameter names |  |
| TC-53e60d6c | Get-Content UTF-8 default | reads UTF-8 without BOM when Encoding is omitted |  |
| TC-2740cdef | Get-Content UTF-8 default | keeps an explicit encoding override |  |
| TC-31e75b39 | Set-Content UTF-8 and LF default | writes UTF-8 without BOM and LF |  |
| TC-00b33b88 | Set-Content UTF-8 and LF default | does not write with WhatIf |  |
| TC-cd20126f | Set-Content UTF-8 and LF default | keeps an explicit non-UTF8 encoding |  |
| TC-301875b9 | Add-Content UTF-8 and LF default | creates a file that does not exist yet |  |
| TC-afd092c3 | Add-Content UTF-8 and LF default | normalizes a new file selected by an escaped wildcard path |  |
| TC-ef7477f9 | Add-Content UTF-8 and LF default | converts existing targets when another target does not exist yet |  |
| TC-fac9958e | Add-Content UTF-8 and LF default | converts a file path supplied through the pipeline before appending |  |
| TC-6af7df74 | Add-Content UTF-8 and LF default | normalizes relative pipeline paths in different directories when ExistingTarget is &lt;ExistingTarget&gt; | ExistingTarget=$true<br>ExistingTarget=$false |
| TC-f66e19e7 | Add-Content UTF-8 and LF default | converts existing Unicode content and appends UTF-8 with LF |  |
| TC-8fd9a9ed | Add-Content UTF-8 and LF default | normalizes the written target after PassThru changes location when ExistingTarget is &lt;ExistingTarget&gt; | ExistingTarget=$true<br>ExistingTarget=$false |
| TC-d84b02bf | Add-Content UTF-8 and LF default | appends to a read-only file with Force and restores its attributes |  |
| TC-5b924464 | Content file attribute restoration | restores ReadOnly without replacing other current attributes |  |
| TC-d06f0616 | Out-File UTF-8 and LF default | closes the file and restores ReadOnly when formatting initialization fails |  |
| TC-09dbbf00 | Out-File UTF-8 and LF default | writes formatted text as UTF-8 without BOM and LF |  |
| TC-7dd34070 | Out-File UTF-8 and LF default | writes a directly supplied InputObject |  |
| TC-a174f2a4 | Out-File UTF-8 and LF default | appends to an existing Unicode file and converts it |  |
| TC-3c1ed34a | Out-File UTF-8 and LF default | appends to a read-only file with Force and restores its attributes |  |
| TC-f680af1a | Out-File UTF-8 and LF default | does not write with WhatIf |  |
| TC-2e10c0df | Out-File UTF-8 and LF default | writes without line separators with NoNewline |  |
| TC-d5cf12be | Out-File UTF-8 and LF default | keeps an explicit non-UTF8 encoding |  |
| TC-a9c87a28 | Out-File UTF-8 and LF default | does not replace an existing file with NoClobber |  |
| TC-5c3957d9 | Command override state | places every proxy when the module is imported |  |
| TC-80e4085b | Command override state | resolves the original cmdlet for a disabled command |  |
| TC-318d839c | Command override state | keeps every command that was not named |  |
| TC-a27f7ad4 | Command override state | disables several commands at once |  |
| TC-ed07c2e0 | Command override state | places the proxy again after it was disabled |  |
| TC-48c22221 | Command override state | keeps the state when the same state is requested again |  |
| TC-39de9e8c | Command override state | keeps the proxy with WhatIf |  |
| TC-a4d760e0 | Command override state | rejects a command that PSWinUtil does not override |  |
| TC-690fd950 | Command override state | reads with the original encoding default while the Get-Content override is disabled |  |
| TC-cc0ed793 | Command override state | writes like the original cmdlet while the Set-Content override is disabled |  |
| TC-a7e419b9 | Command override state | appends like the original cmdlet while the Add-Content override is disabled |  |
| TC-bfc6932d | Command override state | writes like the original cmdlet while the Out-File override is disabled |  |

#### [ContentCommandOverrides.Tests.ps1](../../tests/integration/ContentCommandOverrides.Tests.ps1)

| ID | Target | Purpose | Inputs |
| --- | --- | --- | --- |
| TC-c5be0c41 | Content command override integration | uses the proxy for unqualified content commands |  |
| TC-e18da8ed | Content command override integration | restores every proxy when the module is imported again |  |
| TC-cac06caa | Content command override integration | writes UTF-8 without BOM and LF through every write command |  |

#### [CudnnCatalog.NetworkIntegration.Tests.ps1](../../tests/integration/CudnnCatalog.NetworkIntegration.Tests.ps1)

| ID | Target | Purpose | Inputs |
| --- | --- | --- | --- |
| TC-c79c779f | NVIDIA cuDNN publisher manifests | selects the CUDA &lt;CudaMajor&gt; Windows package in release &lt;Version&gt; | CudaMajor=12, Version=8.9.7.29<br>CudaMajor=13, Version=9.29.0 |
| TC-ea99d4e8 | NVIDIA cuDNN publisher manifests | rejects a requested CUDA variant not present in a flat manifest |  |

#### [DefaultBrowserDownload.Tests.ps1](../../tests/integration/DefaultBrowserDownload.Tests.ps1)

| ID | Target | Purpose | Inputs |
| --- | --- | --- | --- |
| TC-b689182c | Invoke-WUDefaultBrowserDownload | gets the file name from Uri |  |
| TC-8d419730 | Invoke-WUDefaultBrowserDownload | requires FileName when Uri has no file segment |  |
| TC-ca7870d2 | Invoke-WUDefaultBrowserDownload | rejects a FileName that is not a leaf name |  |
| TC-bea5ca74 | Invoke-WUDefaultBrowserDownload | requires an existing download directory |  |
| TC-bff65b65 | Invoke-WUDefaultBrowserDownload | requires Force when the target file exists |  |
| TC-9f04e9b3 | Invoke-WUDefaultBrowserDownload | checks the target once and preserves a file that appears after ShouldProcess |  |
| TC-ea8e6d11 | Invoke-WUDefaultBrowserDownload | does not start the browser download with WhatIf |  |
| TC-60222201 | Invoke-WUDefaultBrowserDownload | returns the completed file path |  |
| TC-774538c7 | Invoke-WUDefaultBrowserDownload | replaces an existing target only with Force |  |
| TC-537f87f9 | Invoke-WUDefaultBrowserDownload | removes browser partial files before starting |  |
| TC-4ac9839a | Invoke-WUDefaultBrowserDownload | returns the target when browser partial files are gone even if it is locked |  |
| TC-a6db6054 | Invoke-WUDefaultBrowserDownload | resets the timeout while a partial download continues to grow |  |
| TC-0c52c89c | Invoke-WUDefaultBrowserDownload | resets the timeout when a nonempty partial file is first observed |  |
| TC-6bfabcd3 | Invoke-WUDefaultBrowserDownload | does not reset the timeout when a partial file shrinks and grows to its prior size |  |
| TC-2e8f56ea | Invoke-WUDefaultBrowserDownload | does not reset the timeout when a partial file reappears at the same size |  |
| TC-0ae45d9a | Invoke-WUDefaultBrowserDownload | times out when the target file is not created |  |

#### [DevelopmentVersions.NetworkIntegration.Tests.ps1](../../tests/integration/DevelopmentVersions.NetworkIntegration.Tests.ps1)

| ID | Target | Purpose | Inputs |
| --- | --- | --- | --- |
| TC-21c12c72 | Development tool version catalogs | finds a published RubyInstaller version with a numeric revision |  |

#### [DirectoryOperations.Tests.ps1](../../tests/integration/DirectoryOperations.Tests.ps1)

| ID | Target | Purpose | Inputs |
| --- | --- | --- | --- |
| TC-8a28f0db | Clear-WUDirectory | removes every entry, including hidden and read-only files, and keeps the directory |  |
| TC-cb7cea3f | Clear-WUDirectory | removes a directory link inside the directory without touching the linked directory |  |
| TC-5cd3f31a | Clear-WUDirectory | removes nothing with WhatIf |  |
| TC-bb9282ed | Clear-WUDirectory | refuses a &lt;Kind&gt; before removing anything | Kind=volume root<br>Kind=directory link<br>Kind=file |
| TC-e9922ec6 | Merge-WUDirectory | adds missing files and keeps existing destination files without Overwrite |  |
| TC-b0e7d09f | Merge-WUDirectory | replaces existing destination files with Overwrite and keeps files only in the destination |  |
| TC-f725361b | Merge-WUDirectory | accepts a sibling destination whose name starts with the source name |  |
| TC-f8d8019d | Merge-WUDirectory | refuses a destination that is &lt;Case&gt; | Case=the source, Relative=&#39;&#39;<br>Case=inside the source, Relative=nested\\copy |
| TC-e2b7a32a | Merge-WUDirectory | reports a robocopy failure |  |
| TC-7c2d3430 | Merge-WUDirectory | copies nothing with WhatIf |  |
| TC-89cefe05 | Batch command arguments | delivers &lt;Value&gt; to a batch file unchanged | Value=plain<br>Value=two words<br>Value=a&amp;b<br>Value=a&lt;b<br>Value=a&gt;b<br>Value=a&#124;b<br>Value=a^b<br>Value=(group)<br>Value=C:\\Program Files\\tool.exe |
| TC-669060d6 | Batch command arguments | keeps an empty argument as its own argument |  |
| TC-3d20e72d | Batch command arguments | refuses &lt;Name&gt;, which cmd.exe would expand or misread | Name=a double quote, Value=say &quot;hi&quot;<br>Name=a percent sign, Value=%PATH%<br>Name=an exclamation mark, Value=hello!<br>Name=a control character, Value=tab	here<br>Name=a trailing backslash, Value=C:\\folder\\ |
| TC-118fd84f | Batch command arguments | refuses a command path that cmd.exe would expand |  |

#### [DockerDaemon.Tests.ps1](../../tests/integration/DockerDaemon.Tests.ps1)

| ID | Target | Purpose | Inputs |
| --- | --- | --- | --- |
| TC-456d5469 | Docker on the Windows runner | lists containers with the real daemon |  |
| TC-8890c7bf | Docker on the Windows runner | keeps a named volume under WhatIf and removes it when confirmed |  |

#### [DockerLogin.Tests.ps1](../../tests/integration/DockerLogin.Tests.ps1)

| ID | Target | Purpose | Inputs |
| --- | --- | --- | --- |
| TC-9006e1b3 | Connect-WUDockerArtifactory | passes the token on standard input as UTF-8 without a byte order mark |  |
| TC-0e3b9e18 | Connect-WUDockerArtifactory | reports a failed sign-in |  |
| TC-b7cdd399 | Connect-WUDockerArtifactory | starts no sign-in with WhatIf |  |

#### [DownloadResponseServer.Tests.ps1](../../tests/integration/DownloadResponseServer.Tests.ps1)

| ID | Target | Purpose | Inputs |
| --- | --- | --- | --- |
| TC-3f17d842 | HTTP download response server integration | rejects a 64-bit out-of-range offset without stopping the server |  |

#### [EnvironmentSettingFile.Tests.ps1](../../tests/integration/EnvironmentSettingFile.Tests.ps1)

| ID | Target | Purpose | Inputs |
| --- | --- | --- | --- |
| TC-b9f5f81e | Environment setting files through the public command | loads a literal data file into each selected scope |  |
| TC-6e6f6608 | Environment setting files through the public command | loads wildcard paths and previews without applying settings |  |
| TC-8175a97e | Environment setting files through the public command | rejects invalid data &lt;Data&gt; without applying any values | Data=&#39;not a hashtable&#39;<br>Data=@{ &#39;INVALID=NAME&#39; = &#39;value&#39; }<br>Data=@{ INVALID_VALUE = 123 } |
| TC-5d1b8346 | Environment setting files through the public command | rejects a missing file |  |
| TC-9d459530 | Environment setting files through the public command | rejects a file with an unsupported extension |  |

#### [EnvironmentVariable.Machine.Tests.ps1](../../tests/integration/EnvironmentVariable.Machine.Tests.ps1)

| ID | Target | Purpose | Inputs |
| --- | --- | --- | --- |
| TC-5d071952 | Machine environment variable integration | sets a Machine environment variable |  |
| TC-703036d1 | Machine environment variable integration | stores and reads a &lt;Kind&gt; Machine value | Expand=$true, Kind=ExpandString, Value=%SystemRoot%\\System32<br>Expand=$false, Kind=String, Value=100% |
| TC-2982732c | Machine environment variable integration | gets a Machine environment variable |  |
| TC-c95de961 | Machine environment variable integration | removes a Machine environment variable |  |
| TC-fac93847 | Machine environment variable integration | removes a Machine environment variable with a null value |  |

#### [EnvironmentVariable.Process.Tests.ps1](../../tests/integration/EnvironmentVariable.Process.Tests.ps1)

| ID | Target | Purpose | Inputs |
| --- | --- | --- | --- |
| TC-f957c878 | Process environment variable integration | sets a Process environment variable |  |
| TC-014524d0 | Process environment variable integration | gets a Process environment variable |  |
| TC-56326863 | Process environment variable integration | removes a Process environment variable |  |
| TC-d93fe945 | Process environment variable integration | removes a Process environment variable with a null value |  |

#### [EnvironmentVariable.User.Tests.ps1](../../tests/integration/EnvironmentVariable.User.Tests.ps1)

| ID | Target | Purpose | Inputs |
| --- | --- | --- | --- |
| TC-c32e12ef | User environment variable integration | reloads a &lt;Kind&gt; user value using the Windows user environment block | Expand=$true, Kind=ExpandString<br>Expand=$false, Kind=String |
| TC-79e850f8 | User environment variable integration | sets a User environment variable |  |
| TC-7f4e77a9 | User environment variable integration | stores references as expandable values and returns the unexpanded saved state |  |
| TC-15b226ec | User environment variable integration | replaces an expandable value with a plain &lt;Value&gt; value | Value=100%<br>Value=C:\\Tools |
| TC-15f16938 | User environment variable integration | expands a persistent reference using the saved user value instead of a stale process value |  |
| TC-faafd644 | User environment variable integration | removes multiple variables from Process and User with &lt;InputKind&gt; input | InputKind=array<br>InputKind=pipeline |
| TC-36b13ddb | User environment variable integration | previews persistent removal of multiple variables |  |
| TC-bec855c1 | User environment variable integration | does not write persistent state with WhatIf |  |
| TC-338bc1a4 | User environment variable integration | saves pipeline values without emitting notification results |  |
| TC-4a563c09 | User environment variable integration | removes a User environment variable with an empty value |  |
| TC-0fbe6a29 | User environment variable integration | gets a User environment variable |  |
| TC-de2f4866 | User environment variable integration | removes a User environment variable |  |
| TC-5e5987bb | User environment variable integration | removes a User environment variable with a null value |  |

#### [FileTreeContent.Tests.ps1](../../tests/integration/FileTreeContent.Tests.ps1)

| ID | Target | Purpose | Inputs |
| --- | --- | --- | --- |
| TC-378d182b | Get-WUFileTreeWithContent | does not follow a junction back into the same directory |  |
| TC-a4daf8b5 | Get-WUFileTreeWithContent | treats undecodable UTF-8 as binary content |  |
| TC-3caf530a | Get-WUFileTreeWithContent | uses Path as the default parameter set |  |
| TC-4d56a2e6 | Get-WUFileTreeWithContent | returns typed objects with exact text content |  |
| TC-2d2ea038 | Get-WUFileTreeWithContent | uses the current location when no path is specified |  |
| TC-208d501e | Get-WUFileTreeWithContent | applies minimum and maximum depth to directory inputs |  |
| TC-7e45820f | Get-WUFileTreeWithContent | always returns a directly specified file |  |
| TC-dc35858b | Get-WUFileTreeWithContent | accepts multiple pipeline paths |  |
| TC-938b93fd | Get-WUFileTreeWithContent | expands wildcard Path values |  |
| TC-ea516224 | Get-WUFileTreeWithContent | returns null content for a binary file |  |
| TC-390f7b53 | Get-WUFileTreeWithContent | writes escaped XML fragments for all item types |  |
| TC-3243ac81 | Get-WUFileTreeWithContent | rejects file content that XML cannot represent |  |
| TC-dd9738a1 | Get-WUFileTreeWithContent | writes one XML container for pipeline input |  |
| TC-17a85278 | Get-WUFileTreeWithContent | rejects a missing path |  |
| TC-badcf85c | Get-WUFileTreeWithContent | rejects an invalid depth range |  |

#### [FlutterRelease.NetworkIntegration.Tests.ps1](../../tests/integration/FlutterRelease.NetworkIntegration.Tests.ps1)

| ID | Target | Purpose | Inputs |
| --- | --- | --- | --- |
| TC-78763627 | Flutter release metadata integration | resolves a published &lt;Channel&gt; Windows SDK archive | Channel=stable<br>Channel=beta |

#### [FlutterSdk.Tests.ps1](../../tests/integration/FlutterSdk.Tests.ps1)

| ID | Target | Purpose | Inputs |
| --- | --- | --- | --- |
| TC-402748e7 | Get-WUFlutterSdkUrl | returns the current release for the selected channel and architecture |  |
| TC-60e889e3 | Get-WUFlutterSdkUrl | applies the channel when selecting a specific version |  |
| TC-93472ec5 | Get-WUFlutterSdkUrl | uses the newest matching architecture when the current hash has another architecture |  |
| TC-1b9c8457 | Get-WUFlutterSdkUrl | treats a legacy release without architecture metadata as x64 |  |
| TC-7da4fb3a | Get-WUFlutterSdkUrl | does not return another architecture when the requested architecture is unavailable |  |
| TC-891fc881 | Get-WUFlutterSdkUrl | rejects a channel that has no supported Windows release archive | Channel=dev<br>Channel=master |
| TC-9e561824 | Get-WUFlutterSdkUrl | reports an HTTP request failure |  |
| TC-957ef601 | Get-WUFlutterSdkUrl | reports a missing archive path |  |
| TC-46a1b250 | Assert-WUFlutterSdkInstallation | displays command output and accepts a zero exit code |  |
| TC-850aac23 | Assert-WUFlutterSdkInstallation | reports a nonzero exit code |  |
| TC-e772f1f6 | Assert-WUFlutterSdkInstallation | can display a report without using its exit code as a success condition |  |
| TC-d05fe948 | Install-WUFlutterSdk | does not start the operation with WhatIf |  |
| TC-60100cce | Install-WUFlutterSdk | does not create the default installation when previewing it |  |
| TC-4cb3db68 | Install-WUFlutterSdk | fails when the destination path is an existing file |  |
| TC-9e9ee639 | Install-WUFlutterSdk | fails when the Flutter path is an existing file |  |
| TC-40452829 | Install-WUFlutterSdk | installs the package, configures the user PATH, refreshes the process, and runs the SDK commands |  |
| TC-1fbeac8e | Install-WUFlutterSdk | replaces an existing installation after the SDK commands succeed |  |
| TC-a1bf2973 | Install-WUFlutterSdk | keeps the new installation when removing the old SDK backup fails |  |
| TC-5e38f1ba | Install-WUFlutterSdk | keeps an existing installation when the extracted SDK cannot be placed |  |
| TC-059e18a6 | Install-WUFlutterSdk | restores an existing installation when PATH configuration fails |  |
| TC-bfa7679e | Install-WUFlutterSdk | restores an existing installation when flutter version fails |  |
| TC-430b291d | Install-WUFlutterSdk | restores an existing installation when dart version fails |  |

#### [GeneralUtilities.Tests.ps1](../../tests/integration/GeneralUtilities.Tests.ps1)

| ID | Target | Purpose | Inputs |
| --- | --- | --- | --- |
| TC-19161536 | File system utility integration | converts and tests a temporary file and directory |  |
| TC-aeb484f0 | PowerShell parser integration | parses valid and invalid temporary scripts |  |
| TC-2d36a6c1 | URI and random string integration | uses System.Uri without network access |  |
| TC-48fa080b | URI and random string integration | creates random strings with the required format |  |
| TC-9204669b | Administrator script validation integration | validates a script without opening the UAC interface |  |

#### [Get-WUEnvironmentVariable.Tests.ps1](../../tests/integration/Get-WUEnvironmentVariable.Tests.ps1)

| ID | Target | Purpose | Inputs |
| --- | --- | --- | --- |
| TC-66ef1a23 | Get-WUEnvironmentVariable | gets a variable from the selected scope |  |
| TC-8736162c | Get-WUEnvironmentVariable | gets multiple variables from the pipeline |  |
| TC-7679b8d1 | Get-WUEnvironmentVariable | gets a variable from multiple scopes in the specified order |  |
| TC-46e42f30 | Get-WUEnvironmentVariable | returns no value when the variable does not exist |  |
| TC-a353f654 | Get-WUEnvironmentVariable | rejects an invalid environment variable name |  |

#### [GitOperations.Tests.ps1](../../tests/integration/GitOperations.Tests.ps1)

| ID | Target | Purpose | Inputs |
| --- | --- | --- | --- |
| TC-8dab3835 | Git operations in a temporary repository | creates a commit and returns the branch name with an identically named tag |  |
| TC-b9fb9f64 | Git operations in a temporary repository | pauses a real interactive rebase despite inherited editor and abbreviation settings |  |
| TC-e1b60d6c | Git operations in a temporary repository | writes a relative exclusions file at the repository root when invoked from a subdirectory |  |
| TC-a4cb1d32 | Git operations in a temporary repository | fetches every configured remote with All |  |
| TC-d444ce06 | Git operations in a temporary repository | replaces a rewritten branch on the remote but refuses when the remote moved |  |
| TC-b0036954 | Git operations in a temporary repository | checks out one selected submodule and its nested submodule with Recurse |  |
| TC-3cde8d4f | Git operations in a temporary repository | keeps working tree changes when a hard reset runs under WhatIf |  |
| TC-ae14aa9b | Git operations in a temporary repository | starts no rebase when a commit edit runs under WhatIf |  |
| TC-bd5d20ff | Git operations in a temporary repository | restores only the selected paths to HEAD in the index and the working tree |  |
| TC-52ee8f0a | Git operations in a temporary repository &gt; with a bare remote | pushes the current branch, and pushes nothing with WhatIf |  |
| TC-3db6ef43 | Git operations in a temporary repository &gt; with a bare remote | resets the current branch to the remote branch and discards local commits and changes |  |
| TC-2528bbfc | Git operations in a temporary repository &gt; with a bare remote | deletes only the selected remote branch, and deletes nothing with WhatIf |  |
| TC-7dee2a83 | Git operations in a temporary repository | drops only the selected stash |  |
| TC-95966f3e | Git operations in a temporary repository &gt; credential removal | removes the saved credential for one HTTPS host and keeps the others |  |
| TC-c4d3213d | Git operations in a temporary repository &gt; credential removal | also removes the local credential helper setting with RemoveHelperSetting |  |
| TC-3863bec3 | Git operations in a temporary repository &gt; credential removal | refuses &lt;Case&gt; and keeps every saved credential | Case=a URI that is not HTTPS, Uri=http://git.example.test/team/project.git<br>Case=a URI with user information, Uri=https://user@git.example.test/team/project.git<br>Case=a URI with a query, Uri=https://git.example.test/team/project.git?ref=main<br>Case=a URI with a fragment, Uri=https://git.example.test/team/project.git#readme |
| TC-e0741f1d | Git operations in a temporary repository &gt; configuration | writes &lt;Key&gt; to the &lt;Scope&gt; configuration with &lt;Command&gt; | Command=Invoke-WUGitConfigSetDefaultBranch, Expected=trunk, Key=init.defaultBranch, Parameters=Hashtable, Scope=global<br>Command=Invoke-WUGitConfigSetEmail, Expected=new@example.invalid, Key=user.email, Parameters=Hashtable, Scope=global<br>Command=Invoke-WUGitConfigSetUsername, Expected=New Name, Key=user.name, Parameters=Hashtable, Scope=global<br>Command=Invoke-WUGitConfigSetHttpBuffer, Expected=524288000, Key=http.postBuffer, Parameters=Hashtable, Scope=global<br>Command=Invoke-WUGitConfigEnablePruneFetch, Expected=true, Key=fetch.prune, Parameters=Hashtable, Scope=global<br>Command=Invoke-WUGitConfigEnableRebaseOnPull, Expected=true, Key=pull.rebase, Parameters=Hashtable, Scope=global<br>Command=Invoke-WUGitConfigUseCredentialManager, Expected=manager, Key=credential.helper, Parameters=Hashtable, Scope=global<br>Command=Invoke-WUGitConfigSetEmail, Expected=local@example.invalid, Key=user.email, Parameters=Hashtable, Scope=local<br>Command=Invoke-WUGitConfigEnableRebaseOnPull, Expected=true, Key=pull.rebase, Parameters=Hashtable, Scope=local<br>Command=Invoke-WUGitConfigEnableOriginAllFetch, Expected=+refs/heads/*:refs/remotes/origin/*, Key=remote.origin.fetch, Parameters=Hashtable, Scope=local |
| TC-012708c7 | Git operations in a temporary repository &gt; commits and the working tree | shows the patch of a commit, a range, and uncommitted changes |  |
| TC-d61a826b | Git operations in a temporary repository &gt; commits and the working tree | amends the last commit with staged changes and keeps its message |  |
| TC-dd8cadc1 | Git operations in a temporary repository &gt; commits and the working tree | removes the last commit and keeps its changes staged |  |
| TC-8d0a1f08 | Git operations in a temporary repository &gt; commits and the working tree | reverts a commit with a new commit or only in the working tree |  |
| TC-42720dd8 | Git operations in a temporary repository &gt; commits and the working tree | stashes tracked and untracked changes, lists and shows them, and pops them back |  |
| TC-c7f25585 | Git operations in a temporary repository &gt; commits and the working tree | applies a commit from another branch, and stops, continues, or aborts on a conflict |  |
| TC-56377fde | Git operations in a temporary repository &gt; commits and the working tree | continues or aborts a paused rebase |  |
| TC-e8194ca5 | Git operations in a temporary repository &gt; with an updated remote | rebases local commits on the remote branch with &lt;Command&gt; | Command=Invoke-WUGitPullRebase, Parameters=Hashtable<br>Command=Invoke-WUGitRebaseBase, Parameters=Hashtable |
| TC-f371a65f | Git operations in a temporary repository &gt; with an updated remote | fast-forwards the base branch and rebases the current branch on it |  |
| TC-132aa77f | Git operations in a temporary repository &gt; with an updated remote | refuses to update the base branch with uncommitted changes |  |
| TC-7ff2fa70 | Git operations in a temporary repository &gt; with an updated remote | fetches a commit that is not available locally before applying it |  |
| TC-386d496c | Git operations in a temporary repository &gt; with an updated remote | clones only the latest commit and later fetches the full history |  |

#### [HttpDownloadResponses.Tests.ps1](../../tests/integration/HttpDownloadResponses.Tests.ps1)

| ID | Target | Purpose | Inputs |
| --- | --- | --- | --- |
| TC-d5fe03bc | HTTP download transport integration | downloads exact bytes through HttpClient and the file system |  |
| TC-4fe7986a | HTTP download transport integration | completes a partial file when the server &lt;Mode&gt; | Mode=resume<br>Mode=ignore |
| TC-bf2f2c9f | HTTP download transport integration | resumes automatically after a connection closes during transfer |  |
| TC-c92264a1 | HTTP download transport integration | preserves saved bytes after &lt;Mode&gt; without leaving the file locked | Mode=fail<br>Mode=invalid |
| TC-a7c6d8f2 | HTTP download transport integration | does not create a file with WhatIf |  |

#### [HttpFileDownload.Tests.ps1](../../tests/integration/HttpFileDownload.Tests.ps1)

| ID | Target | Purpose | Inputs |
| --- | --- | --- | --- |
| TC-fc8b1ddd | Resumable HTTP download | resumes after one interrupted response |  |
| TC-0c28f8fd | Resumable HTTP download | resumes from each new position after multiple interruptions |  |
| TC-63f78cc4 | Resumable HTTP download | stops when a resumed response writes no data |  |
| TC-2781f5c8 | Resumable HTTP download | rejects a file as the destination parent before sending a request |  |
| TC-cc00b0f6 | Resumable HTTP download | creates missing destination parent directories before downloading |  |

#### [InstallerExecutionPolicy.Tests.ps1](../../tests/integration/InstallerExecutionPolicy.Tests.ps1)

| ID | Target | Purpose | Inputs |
| --- | --- | --- | --- |
| TC-14817f96 | One-line installer under each execution policy of its window | installs PSWinUtil under &lt;Policy&gt;, and the module &lt;Import&gt; | Import=is blocked, Policy=Restricted<br>Import=is blocked, Policy=AllSigned<br>Import=loads, Policy=RemoteSigned<br>Import=loads, Policy=Unrestricted<br>Import=loads, Policy=Bypass |
| TC-399c77c8 | README installation command under machine and user execution policies | installs PSWinUtil and loads it in a new window when &lt;Name&gt; | CurrentUser=Undefined, GroupPolicy=$null, Loads=$true, LocalMachine=Restricted, Name=a new client has Restricted for the machine<br>CurrentUser=Undefined, GroupPolicy=$null, Loads=$true, LocalMachine=AllSigned, Name=the machine requires AllSigned<br>CurrentUser=AllSigned, GroupPolicy=$null, Loads=$true, LocalMachine=RemoteSigned, Name=the user requires AllSigned<br>CurrentUser=Restricted, GroupPolicy=$null, Loads=$true, LocalMachine=RemoteSigned, Name=the user has Restricted<br>CurrentUser=Bypass, GroupPolicy=$null, Loads=$true, LocalMachine=Restricted, Name=the user has Bypass<br>CurrentUser=Undefined, GroupPolicy=$null, Loads=$true, LocalMachine=Undefined, Name=no policy is set<br>CurrentUser=Restricted, GroupPolicy=RemoteSigned, Loads=$true, LocalMachine=Restricted, Name=Group Policy allows RemoteSigned over a Restricted user policy<br>CurrentUser=Undefined, GroupPolicy=AllSigned, Loads=$false, LocalMachine=RemoteSigned, Name=Group Policy requires AllSigned |

#### [Invoke-WUHttpFileDownload.NetworkIntegration.Tests.ps1](../../tests/integration/Invoke-WUHttpFileDownload.NetworkIntegration.Tests.ps1)

| ID | Target | Purpose | Inputs |
| --- | --- | --- | --- |
| TC-c8aecd74 | Invoke-WUHttpFileDownload with the Google Android CLI server | reconstructs Android CLI after one Range resume |  |
| TC-d5bb381c | Invoke-WUHttpFileDownload with the Google Android CLI server | reconstructs Android CLI after two Range resumes |  |

#### [KeyboardRemapping.Tests.ps1](../../tests/integration/KeyboardRemapping.Tests.ps1)

| ID | Target | Purpose | Inputs |
| --- | --- | --- | --- |
| TC-10ad4ae7 | Keyboard remapping commands | adds, gets, and removes one mapping |  |
| TC-1b815eed | Keyboard remapping commands | does not add a mapping with WhatIf |  |

#### [MicrosoftStorePackages.NetworkIntegration.Tests.ps1](../../tests/integration/MicrosoftStorePackages.NetworkIntegration.Tests.ps1)

| ID | Target | Purpose | Inputs |
| --- | --- | --- | --- |
| TC-6ce26fa3 | Microsoft Store installer packages | publishes &lt;Product&gt; in the Microsoft Store source | Product=ChatGPT, ProductId=9NT1R1C2HH7J<br>Product=LINE Desktop, ProductId=XPFCC4CD725961 |

#### [NativeCommand.Tests.ps1](../../tests/integration/NativeCommand.Tests.ps1)

| ID | Target | Purpose | Inputs |
| --- | --- | --- | --- |
| TC-b95d01e6 | Invoke-WUNativeCommand | passes a process argument unchanged and returns captured output | Value=&#39;&#39;<br>Value=two words<br>Value=say&quot;hello<br>Value=C:\\folder\\<br>Value=C:\\path with spaces\\<br>Value=two	words |
| TC-915415c0 | Invoke-WUNativeCommand | passes a batch argument unchanged through cmd.exe | Value=&#39;&#39;<br>Value=two words<br>Value=a&amp;b<br>Value=a&#124;b<br>Value=a&gt;b<br>Value=a(b)<br>Value=a^b<br>Value=C:\\folder<br>Value=C:\\path with spaces |
| TC-690fffdf | Invoke-WUNativeCommand | rejects batch arguments that cmd.exe would reinterpret | Value=a%b<br>Value=a!b<br>Value=say&quot;hello<br>Value=x&quot; &amp; echo INJECTED &amp; rem &quot;<br>Value=C:\\folder\\<br>Value=C:\\path with spaces\\<br>Value=two	words |
| TC-61c785db | Invoke-WUNativeCommand | runs a batch file without arguments |  |
| TC-aa55dac8 | Invoke-WUNativeCommand | runs a .bat file with an argument |  |
| TC-80ca424f | Invoke-WUNativeCommand | runs a batch command found on PATH with distinct argument values |  |
| TC-444789d5 | Invoke-WUNativeCommand | returns a failed result when the error is ignored |  |
| TC-c811b987 | Invoke-WUNativeCommand | writes a structured error when error handling continues |  |
| TC-dab0093d | Invoke-WUNativeCommand | stops on failure when the caller requests terminating errors |  |
| TC-94532600 | Invoke-WUNativeCommand | reports a failing batch command with its exit code |  |
| TC-c4f6eabd | Invoke-WUNativeCommand | treats a selected exit code as success without changing the actual exit code |  |
| TC-8ff7f2b3 | Invoke-WUNativeCommand | does not capture output unless requested |  |
| TC-779c92c7 | Invoke-WUNativeCommand | evaluates ShouldProcess with the command and arguments immediately before execution |  |

#### [NewAndroidEmulator.Tests.ps1](../../tests/integration/NewAndroidEmulator.Tests.ps1)

| ID | Target | Purpose | Inputs |
| --- | --- | --- | --- |
| TC-6c44662b | Android SDK and AVD integration | creates a real AVD using the selected image and newest installed Pixel profile |  |
| TC-bd7d3e83 | Android SDK and AVD integration | rejects duplicate names without overwriting an existing configuration |  |
| TC-e31cf01f | Android SDK and AVD integration | removes a real AVD and keeps it with WhatIf |  |
| TC-698daeaf | Android SDK and AVD integration | leaves the isolated AVD home unchanged with WhatIf |  |

#### [NotoSansJp.NetworkIntegration.Tests.ps1](../../tests/integration/NotoSansJp.NetworkIntegration.Tests.ps1)

| ID | Target | Purpose | Inputs |
| --- | --- | --- | --- |
| TC-6b3f13ff | Noto Sans JP publisher download | verifies and saves the pinned public font |  |

#### [PSScriptFile.Tests.ps1](../../tests/integration/PSScriptFile.Tests.ps1)

| ID | Target | Purpose | Inputs |
| --- | --- | --- | --- |
| TC-45e2e67d | PowerShell script file behavior | parses a script file |  |
| TC-0c81a178 | PowerShell script file behavior | expands wildcard Path values |  |
| TC-45b80c88 | PowerShell script file behavior | parses LiteralPath without wildcard interpretation |  |
| TC-cdb9de4c | PowerShell script file behavior | accepts LiteralPath for a valid script file |  |

#### [PathEnvironmentVariable.Machine.Tests.ps1](../../tests/integration/PathEnvironmentVariable.Machine.Tests.ps1)

| ID | Target | Purpose | Inputs |
| --- | --- | --- | --- |
| TC-073e1bad | Machine PATH integration | adds a path without changing existing items |  |
| TC-d1d9c7a8 | Machine PATH integration | does not add a normalized duplicate |  |
| TC-a303b956 | Machine PATH integration | removes a path by its normalized value |  |

#### [PathEnvironmentVariable.Process.Tests.ps1](../../tests/integration/PathEnvironmentVariable.Process.Tests.ps1)

| ID | Target | Purpose | Inputs |
| --- | --- | --- | --- |
| TC-c4469b0a | Process PATH integration | prepends pipeline paths in order and removes all normalized matches |  |
| TC-63089c7f | Process PATH integration | preserves literal environment references while comparing their spelling |  |
| TC-3e316bfd | Process PATH integration | previews additions and removals without changing the PATH value |  |
| TC-7fa95246 | Process PATH integration | adds a path without changing existing items |  |
| TC-b03fbe45 | Process PATH integration | does not add a normalized duplicate |  |
| TC-3e2acf1a | Process PATH integration | removes a path by its normalized value |  |

#### [PathEnvironmentVariable.User.Tests.ps1](../../tests/integration/PathEnvironmentVariable.User.Tests.ps1)

| ID | Target | Purpose | Inputs |
| --- | --- | --- | --- |
| TC-3d7e616d | User PATH integration | adds a path without changing existing items |  |
| TC-99ec0273 | User PATH integration | does not add a normalized duplicate |  |
| TC-b12fa580 | User PATH integration | does not add a duplicate when one entry uses an environment variable |  |
| TC-a44aae74 | User PATH integration | removes a path by its normalized value |  |
| TC-ce894143 | User PATH integration | reloads a &lt;Kind&gt; user PATH with USERPROFILE absent from Process | Expand=$true, Kind=ExpandString<br>Expand=$false, Kind=String |
| TC-177ccaf9 | User PATH integration | preserves unresolved references to process-only variables when reloading user PATH |  |
| TC-2593ae05 | User PATH integration | preserves expandable references in the persistent user PATH |  |

#### [PathProperty.Tests.ps1](../../tests/integration/PathProperty.Tests.ps1)

| ID | Target | Purpose | Inputs |
| --- | --- | --- | --- |
| TC-27bbdd1d | ConvertTo-WUFullPath | converts a relative path without requiring it to exist |  |
| TC-43e5c10d | ConvertTo-WUFullPath | accepts multiple pipeline inputs |  |
| TC-4d704bd7 | ConvertTo-WUFullPath | converts PathInfo pipeline input from Resolve-WUPath |  |
| TC-e12bbd74 | ConvertTo-WUFullPath | rejects a non-file-system provider path |  |
| TC-684b7c7c | ConvertTo-WUFullPath | rejects non-file-system PathInfo pipeline input |  |
| TC-111de215 | Resolve-WUPath | preserves Resolve-Path wildcard behavior |  |
| TC-08f0f4b7 | Resolve-WUPath | resolves LiteralPath without wildcard interpretation |  |
| TC-338fade4 | Resolve-WUPath | preserves relative path output |  |
| TC-ed98453f | Resolve-WUPath | accepts path values from the pipeline |  |
| TC-29835dd4 | Resolve-WUPath | returns one path when DenyMultiplePaths receives one result |  |
| TC-f0262c22 | Resolve-WUPath | rejects multiple wildcard results when DenyMultiplePaths is specified |  |
| TC-2e8b39af | Resolve-WUPath | rejects multiple pipeline results when DenyMultiplePaths is specified |  |
| TC-29f80faa | Resolve-WUPath | reports ItemNotFoundException for no result with DenyMultiplePaths |  |
| TC-3e951365 | Resolve-WUPathFromParameterSet | resolves Path for the default Path parameter set name |  |
| TC-19280309 | Resolve-WUPathFromParameterSet | resolves LiteralPath for the default LiteralPath parameter set name |  |
| TC-8aa015cb | Resolve-WUPathFromParameterSet | supports multiple custom path parameter set names |  |
| TC-97803a5a | Resolve-WUPathFromParameterSet | returns a path relative to the current directory |  |
| TC-bcf36151 | Resolve-WUPathFromParameterSet | rejects multiple matching paths when one path is required |  |
| TC-5997fc4a | Resolve-WUPathFromParameterSet | resolves a path using the credentials accepted by its provider |  |
| TC-59204dcd | Resolve-WUPathFromParameterSet | rejects a selected parameter set without a path value |  |
| TC-11dc9eb5 | Resolve-WUPathFromParameterSet | rejects a parameter set mapped to both path parameters |  |
| TC-433d4107 | Resolve-WUPathFromParameterSet | rejects an unsupported parameter set name |  |
| TC-ccbd544e | Test-WUPathProperty | returns false for a missing path |  |
| TC-81fae676 | Test-WUPathProperty | returns true for an existing path when no additional property is specified |  |
| TC-e615e2bc | Test-WUPathProperty | returns one result for each wildcard Path match |  |
| TC-b96594fa | Test-WUPathProperty | returns false for a wildcard Path without matches |  |
| TC-e824bf54 | Test-WUPathProperty | tests LiteralPath values without wildcard interpretation |  |
| TC-4a350be2 | Test-WUPathProperty | tests paths from a non-file-system provider |  |
| TC-3673b65f | Assert-WUPathProperty | produces no output for an existing path |  |
| TC-dd69c486 | Assert-WUPathProperty | reports an error for a missing path |  |
| TC-d4a96aa6 | Assert-WUPathProperty | allows a missing path when AllowNonExisting is specified |  |
| TC-bfdad0ad | Assert-WUPathProperty | expands wildcard Path values |  |
| TC-0c53fa4a | Assert-WUPathProperty | allows a wildcard Path without matches when AllowNonExisting is specified |  |
| TC-ab9d289f | Assert-WUPathProperty | checks LiteralPath values without wildcard interpretation |  |
| TC-78672266 | Assert-WUPathProperty | checks paths from a non-file-system provider |  |

#### [PowerShellGalleryPackages.NetworkIntegration.Tests.ps1](../../tests/integration/PowerShellGalleryPackages.NetworkIntegration.Tests.ps1)

| ID | Target | Purpose | Inputs |
| --- | --- | --- | --- |
| TC-9cec3de7 | PowerShell Gallery installer packages | publishes &lt;PackageName&gt; in PSGallery | PackageName=7Zip4Powershell<br>PackageName=PSScriptAnalyzer<br>PackageName=PSWindowsUpdate |

#### [RegistryProperty.Tests.ps1](../../tests/integration/RegistryProperty.Tests.ps1)

| ID | Target | Purpose | Inputs |
| --- | --- | --- | --- |
| TC-635aee60 | Registry property commands | round-trips a 64-bit integer beyond the 32-bit range |  |
| TC-6267b6db | Registry property commands | preserves unexpanded environment references in ExpandString values |  |
| TC-f6ebcdb7 | Registry property commands | preserves typed array values across repeated writes and updates | Set when the tests run |
| TC-8537d8a9 | Registry property commands | creates and gets a registry property with its type |  |
| TC-668fe851 | Registry property commands | updates a registry property value and type |  |
| TC-fb2976da | Registry property commands | sets, gets, and removes the default registry value |  |
| TC-6d73a817 | Registry property commands | preserves MultiString values |  |
| TC-cc02cc50 | Registry property commands | removes a registry property and preserves its key |  |
| TC-bc82a16b | Registry property commands | does not create a registry key with WhatIf |  |
| TC-5a44f87e | Registry property commands | does not remove a registry property with WhatIf |  |
| TC-25f5de8a | Registry property commands | does nothing for a missing key or property |  |

#### [RegistrySettingCommands.Tests.ps1](../../tests/integration/RegistrySettingCommands.Tests.ps1)

| ID | Target | Purpose | Inputs |
| --- | --- | --- | --- |
| TC-09993a1d | Windows setting command state transitions | sets every supported mode for &lt;Setting&gt; | Command=Set-WUAdvertisingIdMode, Options=@(Disabled, Default), Parameter=Mode, Setting=AdvertisingId<br>Command=Set-WUWindowsUpdateNotificationLevel, Options=@(None, RestartWarningsOnly, Default), Parameter=Level, Setting=WindowsUpdateNotificationLevel |
| TC-bbff2884 | Windows setting command state transitions | enables, disables and previews &lt;Setting&gt; through public commands | 18 data sets |
| TC-3f2ba3c0 | Set-WUWindowsUpdateNotificationLevel policy values | writes the policy values for &lt;Level&gt; | Expected=@(SetUpdateNotificationLevel=DWord:1, UpdateNotificationLevel=DWord:1), Level=RestartWarningsOnly<br>Expected=@(SetUpdateNotificationLevel=DWord:1, UpdateNotificationLevel=DWord:2), Level=None<br>Expected=@(SetUpdateNotificationLevel=absent, UpdateNotificationLevel=absent), Level=Default |

#### [Remove-WUEnvironmentVariable.Tests.ps1](../../tests/integration/Remove-WUEnvironmentVariable.Tests.ps1)

| ID | Target | Purpose | Inputs |
| --- | --- | --- | --- |
| TC-81e42c8f | Remove-WUEnvironmentVariable | removes all names supplied by &lt;InputKind&gt; | InputKind=array<br>InputKind=pipeline<br>InputKind=property pipeline |
| TC-3eae49ff | Remove-WUEnvironmentVariable | previews removal of all names without deleting their values |  |
| TC-56430610 | Remove-WUEnvironmentVariable | accepts an empty pipeline without removing a value |  |

#### [RuntimeCertificateSettings.Tests.ps1](../../tests/integration/RuntimeCertificateSettings.Tests.ps1)

| ID | Target | Purpose | Inputs |
| --- | --- | --- | --- |
| TC-d2ec3332 | Runtime certificate environment integration | sets the literal certificate path without interpreting brackets |  |
| TC-851348d2 | Runtime certificate environment integration | resolves a wildcard to a single certificate |  |
| TC-937149d8 | Runtime certificate environment integration | rejects ambiguous certificate paths and preserves the environment |  |
| TC-b7ba72af | Runtime certificate environment integration | rejects a missing certificate and preserves the environment |  |
| TC-4c073c7b | Runtime certificate environment integration | rejects a directory as a certificate and preserves the environment |  |
| TC-3af2d095 | Runtime certificate environment integration | previews certificate and trust store settings without changing their values |  |

#### [Set-WUEnvironmentVariable.Tests.ps1](../../tests/integration/Set-WUEnvironmentVariable.Tests.ps1)

| ID | Target | Purpose | Inputs |
| --- | --- | --- | --- |
| TC-018601f1 | Set-WUEnvironmentVariable | sets a named variable in the selected scope |  |
| TC-5a2c10ef | Set-WUEnvironmentVariable | sets a named variable in multiple scopes |  |
| TC-7efbe2f7 | Set-WUEnvironmentVariable | does not set a variable with WhatIf |  |
| TC-2d85a8cc | Set-WUEnvironmentVariable | removes a variable when the value is null |  |
| TC-9f66254f | Set-WUEnvironmentVariable | returns the stored state only with PassThru |  |
| TC-7a5b8dbe | Set-WUEnvironmentVariable | does not return the stored state without PassThru |  |
| TC-d471c8a6 | Set-WUEnvironmentVariable | rejects an invalid environment variable name |  |
| TC-416cb16d | Set-WUEnvironmentVariable | rejects a non-string environment variable value |  |

#### [SshKey.Tests.ps1](../../tests/integration/SshKey.Tests.ps1)

| ID | Target | Purpose | Inputs |
| --- | --- | --- | --- |
| TC-cf4162bd | SSH key integration | changes a passphrase and preserves the key after an incorrect passphrase |  |
| TC-60940a8d | SSH key integration | preserves existing keys on duplicate creation and Force WhatIf |  |
| TC-33b2a581 | SSH key integration | creates a private and public key |  |
| TC-200eba6f | SSH key integration | changes a key comment |  |

#### [StartupEntry.Tests.ps1](../../tests/integration/StartupEntry.Tests.ps1)

| ID | Target | Purpose | Inputs |
| --- | --- | --- | --- |
| TC-8f59eaf5 | Startup entry commands | accepts 260 command-line characters and rejects 261 without replacing the entry |  |
| TC-87f66684 | Startup entry commands | preserves argument quoting and respects WhatIf when unregistering |  |
| TC-88fbb981 | Startup entry commands | registers, gets, and unregisters a user startup entry |  |
| TC-2a44bfee | Startup entry commands | does not register a user startup entry with WhatIf |  |
| TC-e00d8646 | Startup entry commands | rejects a directory as the startup executable path |  |
| TC-d32a31ff | Startup entry commands | registers and unregisters a machine startup entry |  |

#### [TcpPort.Tests.ps1](../../tests/integration/TcpPort.Tests.ps1)

| ID | Target | Purpose | Inputs |
| --- | --- | --- | --- |
| TC-b08ef773 | Local TCP port binding integration | rejects port zero because it requests dynamic port allocation |  |
| TC-b82e9d61 | Local TCP port binding integration | returns true for a port after its listener is released |  |
| TC-b3cbd660 | Local TCP port binding integration | returns false while a real listener holds the requested port |  |
| TC-662455d4 | Local TCP port binding integration | tests an IPv6 loopback endpoint independently |  |

#### [Update-WUProcessEnvironment.Tests.ps1](../../tests/integration/Update-WUProcessEnvironment.Tests.ps1)

| ID | Target | Purpose | Inputs |
| --- | --- | --- | --- |
| TC-c3b73a05 | Process environment update integration | copies a Machine variable to the current process |  |
| TC-bc4b1c8c | Process environment update integration | uses a User variable instead of a Machine variable |  |
| TC-ed07db63 | Process environment update integration | combines Machine and User PATH values in order |  |
| TC-38d49ffd | Process environment update integration | does not update the current process with WhatIf |  |

#### [UsbDiskImageVirtualDisk.Tests.ps1](../../tests/integration/UsbDiskImageVirtualDisk.Tests.ps1)

| ID | Target | Purpose | Inputs |
| --- | --- | --- | --- |
| TC-be26b3ed | Raw image writer on a disposable virtual disk | writes whole sectors and preserves bytes beyond the image |  |

#### [UserFontResource.Tests.ps1](../../tests/integration/UserFontResource.Tests.ps1)

| ID | Target | Purpose | Inputs |
| --- | --- | --- | --- |
| TC-712cd0fe | User font resource | loads a font file into the Windows session and unloads it |  |

#### [Waifu2xExtensionGui.NetworkIntegration.Tests.ps1](../../tests/integration/Waifu2xExtensionGui.NetworkIntegration.Tests.ps1)

| ID | Target | Purpose | Inputs |
| --- | --- | --- | --- |
| TC-f5d9d958 | Waifu2x-Extension-GUI publisher release | selects the published full Windows archive with a digest |  |

#### [Waifu2xExtensionGuiArchive.Tests.ps1](../../tests/integration/Waifu2xExtensionGuiArchive.Tests.ps1)

| ID | Target | Purpose | Inputs |
| --- | --- | --- | --- |
| TC-3fd0c126 | Waifu2x-Extension-GUI portable archive extraction | verifies and extracts an archive with the real native command |  |

#### [WinGetPackages.NetworkIntegration.Tests.ps1](../../tests/integration/WinGetPackages.NetworkIntegration.Tests.ps1)

| ID | Target | Purpose | Inputs |
| --- | --- | --- | --- |
| TC-6d148f07 | WinGet community catalog | publishes an exact match for &lt;PackageId&gt; | Set when the tests run |

#### [Windows11Settings.Tests.ps1](../../tests/integration/Windows11Settings.Tests.ps1)

| ID | Target | Purpose | Inputs |
| --- | --- | --- | --- |
| TC-72336ad2 | Windows 11 user setting registry changes | writes both device setup suggestion states |  |
| TC-6f5735fa | Windows 11 user setting registry changes | writes both taskbar alignments |  |
| TC-8a69a099 | Windows 11 user setting registry changes | writes every taskbar search mode |  |
| TC-5a13fbe1 | Windows 11 user setting registry changes | sets and removes the classic context menu default value |  |
| TC-e809d19f | Windows 11 user setting registry changes | writes all Japanese IME half-width values |  |
| TC-c89eb264 | Windows 11 user setting registry changes | changes no registry value when &lt;Command&gt; runs with WhatIf | Command=Enable-WUDeviceSetupSuggestions, Parameters=Hashtable<br>Command=Disable-WUDeviceSetupSuggestions, Parameters=Hashtable<br>Command=Set-WUTaskbarAlignment, Parameters=Hashtable<br>Command=Set-WUTaskbarAlignment, Parameters=Hashtable<br>Command=Set-WUTaskbarSearchMode, Parameters=Hashtable<br>Command=Set-WUTaskbarSearchMode, Parameters=Hashtable<br>Command=Enable-WUClassicContextMenu, Parameters=Hashtable<br>Command=Disable-WUClassicContextMenu, Parameters=Hashtable<br>Command=Set-WUJapaneseImeHalfWidthInput, Parameters=Hashtable |
| TC-097fc2ad | Japanese keyboard layout device behavior | writes and restores US and Japanese keyboard values |  |

#### [WindowsAutoLogon.Tests.ps1](../../tests/integration/WindowsAutoLogon.Tests.ps1)

| ID | Target | Purpose | Inputs |
| --- | --- | --- | --- |
| TC-bc17b5c7 | Windows auto logon commands | gets auto logon state without exposing a password |  |
| TC-11ebafe1 | Windows auto logon commands | sets and removes auto logon data in a dedicated test environment |  |

### Tidy checks

#### [CommandHelp.Tests.ps1](../../tests/tidy/CommandHelp.Tests.ps1)

| ID | Target | Purpose | Inputs |
| --- | --- | --- | --- |
| TC-df4a132d | Command help sources | match the exported commands, their parameters, and the generated command tables |  |
| TC-7c2fc9f6 | Built command help in &lt;Culture&gt; | is complete for every exported function |  |
| TC-2bdfdb24 | Built Japanese command help | is read from the ja-JP help file for every exported function |  |
| TC-ba7450d7 | Built Japanese command help | falls back to English for another culture |  |
| TC-77df727e | Japanese help of &lt;_&gt; | has no placeholders in either language |  |
| TC-ad2dad94 | Japanese help of &lt;_&gt; | translates the synopsis, description, parameters, and examples |  |
| TC-c271fa21 | Japanese help of &lt;_&gt; | keeps the input, output, and notes structure of the English help |  |

#### [Distribution.Tests.ps1](../../tests/tidy/Distribution.Tests.ps1)

| ID | Target | Purpose | Inputs |
| --- | --- | --- | --- |
| TC-e5715721 | Distribution contents | contains the module entry files |  |
| TC-8946cb00 | Distribution contents | contains the registry config data copied by ModuleBuilder |  |
| TC-fc5bd818 | Distribution contents | can be imported through the development command |  |

#### [Documentation.Tests.ps1](../../tests/tidy/Documentation.Tests.ps1)

| ID | Target | Purpose | Inputs |
| --- | --- | --- | --- |
| TC-1728f467 | English document &lt;Path&gt; | has a Japanese version |  |
| TC-44ba33d2 | Japanese document &lt;Path&gt; | has an English version |  |
| TC-75acfa12 | Language line of English document &lt;Path&gt; | links to the Japanese version |  |
| TC-3d6c61da | Language line of Japanese document &lt;Path&gt; | links to the English version |  |
| TC-aae562ae | Relative links in &lt;Path&gt; | point to existing files |  |

#### [ModuleManifest.Tests.ps1](../../tests/tidy/ModuleManifest.Tests.ps1)

| ID | Target | Purpose | Inputs |
| --- | --- | --- | --- |
| TC-93d649b8 | Built module manifest | is valid |  |
| TC-129333ec | Built module manifest | preserves the source release version |  |
| TC-9274f354 | Built module manifest | targets Windows PowerShell 5.1 Desktop |  |
| TC-a755e310 | Built module manifest | has no runtime module dependency |  |
| TC-c43b7278 | Built module manifest | places content command overrides only in Windows PowerShell |  |
| TC-10677d4f | Built module manifest | exports command override controls only in Windows PowerShell |  |
| TC-7389acae | Built module manifest | keeps Invoke-WebRequest as a PowerShell command |  |
| TC-235af5e2 | Built module manifest | accepts multiple Scope values in every scoped public command |  |
| TC-5fcfd7f7 | Built module manifest | uses consistent wildcard and literal parameters for file selectors |  |

#### [NativeAssembly.Tests.ps1](../../tests/tidy/NativeAssembly.Tests.ps1)

| ID | Target | Purpose | Inputs |
| --- | --- | --- | --- |
| TC-60a1b51e | C# source layout | keeps type definitions out of the PowerShell sources |  |
| TC-8b994337 | C# source layout | builds every C# type from a project file |  |
| TC-6cfeaf7a | Native assembly distribution | ships the native assembly inside the module |  |
| TC-6bf3cff1 | Native assembly distribution | loads the native assembly through the built manifest |  |
| TC-823bf990 | Native assembly distribution | exposes the interop types after the module is imported |  |
| TC-8de0c0c1 | Native assembly distribution | loads the native assembly from the module directory |  |
| TC-55dacd1f | Native assembly dependencies | resolves every assembly that the native assembly references |  |
| TC-17909465 | Module distribution contents | contains no test assemblies, test scripts, or debug symbols |  |
| TC-fdb120a2 | HTTP fake server assembly | is built for Windows PowerShell outside the module |  |

### Tool tests

#### [CommandHelp.Tests.ps1](../../tests/tools/CommandHelp.Tests.ps1)

| ID | Target | Purpose | Inputs |
| --- | --- | --- | --- |
| TC-333a7da7 | Command reference generation | replaces only the table rows, in ordinal order with escaped synopses |  |
| TC-83cc675c | Command reference generation | links the Japanese help files for the ja-JP culture |  |
| TC-ae7feba9 | Command reference generation | rejects a command without a help file |  |
| TC-66566b89 | Command reference generation | rejects a help file without a synopsis |  |
| TC-5525b245 | Command reference generation | rejects a document without exactly one command table | Template=# Reference<br><br>Template=&#124; --- &#124; --- &#124;<br><br>&#124; --- &#124; --- &#124;<br> |
| TC-2eeb409e | Command reference generation | writes UTF-8 without BOM and keeps a matching file during checks |  |
| TC-8da858e6 | Command reference generation | rejects a stale table and byte differences without rewriting the file | Difference=Rows<br>Difference=CRLF<br>Difference=BOM |
| TC-6e94d4f3 | Command help files | separates the English and Japanese files and sorts them in ordinal order |  |
| TC-ccc25cd1 | Command help files | normalizes the PlatyPS output for the &lt;Culture&gt; culture | Culture=en-US<br>Culture=ja-JP |
| TC-8c89eea5 | Command help files | defines the fixed text of every help culture |  |
| TC-6d98e778 | Command help files | moves the example code and remarks to their elements and removes links without a URI |  |
| TC-eb85a537 | Command help files | rejects an example without exactly one code block |  |
| TC-79c51b97 | Command help maintenance | creates English and Japanese help with placeholders for a new command |  |
| TC-d4f56608 | Command help maintenance | keeps the written text and refreshes the parameters from the command |  |
| TC-a14b67ea | Command help maintenance | reports and removes the help of a command that is not exported |  |

#### [ReleaseIdentity.Tests.ps1](../../tests/tools/ReleaseIdentity.Tests.ps1)

| ID | Target | Purpose | Inputs |
| --- | --- | --- | --- |
| TC-456eba8f | Get-ReleaseIdentity | resolves the version and tag from the release branch |  |
| TC-9a15ec57 | Get-ReleaseIdentity | accepts a tag that already exists for the same release |  |
| TC-c0b232c2 | Get-ReleaseIdentity | accepts an empty tag list |  |
| TC-bf3efb4a | Get-ReleaseIdentity | ignores tags that are not supported release tags |  |
| TC-bd26580f | Get-ReleaseIdentity | rejects a branch that is not a release branch | Branch=master<br>Branch=release/1.2<br>Branch=release/1.2.3.4<br>Branch=release/01.2.3<br>Branch=release/1.2.3-preview.1<br>Branch=release/1.2.3-preview-1<br>Branch=feature/release/1.2.3 |
| TC-b3432fe3 | Get-ReleaseIdentity | rejects a branch version that does not match the manifest version |  |
| TC-09b60ff2 | Get-ReleaseIdentity | rejects a version older than an existing release tag |  |
| TC-28f7c562 | Get-ReleaseIdentity | treats a stable version as newer than its preview |  |
| TC-e8991ff8 | Get-ReleaseIdentity | rejects a preview older than an existing preview |  |

#### [ReleasePublicationState.Tests.ps1](../../tests/tools/ReleasePublicationState.Tests.ps1)

| ID | Target | Purpose | Inputs |
| --- | --- | --- | --- |
| TC-a00587e5 | Get-ReleasePublicationState | reports an unpublished release when nothing exists yet |  |
| TC-797f87c3 | Get-ReleasePublicationState | reports a tag that already points at the release commit |  |
| TC-92b1389c | Get-ReleasePublicationState | reports a completed release so a rerun skips every publication |  |
| TC-de168cd8 | Get-ReleasePublicationState | rejects a tag that points at another commit |  |
| TC-a0123e04 | Get-ReleasePublicationState | rejects a published Gallery version without its tag |  |
| TC-f08a1c6f | Get-ReleasePublicationState | rejects a GitHub Release published before its tag |  |
| TC-cbf359bb | Get-ReleasePublicationState | rejects a GitHub Release published before the Gallery version |  |

#### [ReleaseVersion.Tests.ps1](../../tests/tools/ReleaseVersion.Tests.ps1)

| ID | Target | Purpose | Inputs |
| --- | --- | --- | --- |
| TC-3ce9a4f7 | Set-ReleaseVersion | updates ModuleVersion and Prerelease for a preview version |  |
| TC-59114b4f | Set-ReleaseVersion | clears Prerelease for the stable version with the same base |  |
| TC-3bdde66b | Set-ReleaseVersion | rejects a version that is not greater than the current version |  |
| TC-471f9dec | Set-ReleaseVersion | rejects a version lower than the current version |  |
| TC-c623823b | Set-ReleaseVersion | rejects an unsupported release version | Version=2.1<br>Version=2.1.0-preview.1<br>Version=2.1.0-preview+1<br>Version=2.1.0-preview-1 |
| TC-4410c7e1 | Set-ReleaseVersion | does not update the manifest with WhatIf |  |

#### [ReleaseWorkflow.Tests.ps1](../../tests/tools/ReleaseWorkflow.Tests.ps1)

| ID | Target | Purpose | Inputs |
| --- | --- | --- | --- |
| TC-ec14cee5 | Release publication queries | reports a Gallery version that exists |  |
| TC-22ff1704 | Release publication queries | includes prerelease packages in an exact Gallery query |  |
| TC-d748877f | Release publication queries | accepts only the Gallery package-not-found error as unpublished |  |
| TC-fec8c746 | Release publication queries | propagates Gallery failures even if they are categorized as not found | ErrorId=HttpRequestFailed, Message=Connection failed.<br>ErrorId=ResourceNotFound, Message=Repository endpoint returned HTTP 404.<br>ErrorId=FindVersionConvertToPSResourceFailure, Message=Invalid Gallery response. |
| TC-8f6816dc | Release publication queries | reports an absent GitHub release after a successful complete query |  |
| TC-04639c7e | Release publication queries | finds a GitHub release beyond the first page |  |
| TC-5174fa04 | Release publication queries | finds a matching GitHub prerelease |  |
| TC-ec317227 | Release publication queries | rejects an incorrect GitHub prerelease state |  |
| TC-9c92d93e | Release publication queries | rejects an unpublished GitHub draft |  |
| TC-7716870f | Release publication queries | propagates GitHub authentication and API failures |  |
| TC-bff679ae | Release publication queries | rejects malformed GitHub responses |  |
| TC-6cf13061 | Release publication queries | uses the remote annotated tag commit to recognize a resumable publication |  |
| TC-08439ea4 | Release publication queries | does not treat a local-only tag as a published remote tag |  |
| TC-ed2e6b55 | Release publication queries | queries a prerelease across Gallery and GitHub |  |
| TC-9e596bac | Release publication queries | waits for a missing Gallery version to appear |  |
| TC-7fa6d633 | Release publication queries | stops the publication wait when the Gallery cannot be queried |  |
| TC-69e06257 | Release publication queries | does not sleep after the final unsuccessful Gallery query |  |
| TC-501ed609 | Invoke-ReleasePublish | honors WhatIf without requiring a key or modifying the artifact |  |
| TC-7eda9566 | Invoke-ReleasePublish | checks the credential before creating the archive or tag |  |
| TC-297d55d9 | Invoke-ReleasePublish | publishes in order and returns exactly one structured result |  |
| TC-4db6b71e | Invoke-ReleasePublish | publishes a prerelease with matching Gallery and GitHub metadata |  |
| TC-a4c9e49c | Invoke-ReleasePublish | reuses a matching local tag after a failed push |  |
| TC-675de454 | Invoke-ReleasePublish | rejects a local tag on a different commit even with WhatIf |  |
| TC-27d01690 | Invoke-ReleasePublish | does not publish to Gallery after a tag push failure |  |
| TC-ea706c59 | Invoke-ReleasePublish | does not create a GitHub Release before Gallery confirmation |  |
| TC-babfbfab | Invoke-ReleasePublish | resumes after Gallery publication without a credential or duplicate publish |  |
| TC-a342cc04 | Invoke-ReleasePublish | skips a completed publication and returns no artifact for attestation |  |
| TC-4318e671 | Invoke-ReleasePublish | rejects an artifact built with a different version even with WhatIf |  |
| TC-32f9f04d | Release checkout validation | uses the committed manifest version and explicitly refreshes origin/master |  |
| TC-b5ef70ef | Release checkout validation | uses the committed prerelease label in the publication version |  |
| TC-c4600153 | Release checkout validation | rejects a checkout on a different commit |  |
| TC-0979cdf8 | Release checkout validation | rejects a nonexistent commit object |  |
| TC-2bc6f6a1 | Release checkout validation | rejects a commit outside origin/master |  |
| TC-0b025acc | Release checkout validation | rejects modified or untracked source files | GitCommand=status<br>GitCommand=ls-files |
| TC-b8ba8122 | Release checkout validation | rejects a branch version that differs from the committed manifest |  |
| TC-e7c4452a | Release checkout validation | does not publish when state inspection fails |  |
| TC-658d35d5 | Committed release manifest | reads the version from the requested commit |  |
| TC-35addab5 | Committed release manifest | reads a prerelease label from the requested commit |  |
| TC-05be26ac | Committed release manifest | rejects a manifest without a version |  |
| TC-e9ba12e3 | Committed release manifest | rejects executable manifest contents without running them |  |
| TC-d9ffbf43 | Committed release manifest | rejects more than one data table |  |
| TC-3f40649e | Invoke-Bump WhatIf | does not write, commit, push, or create a pull request |  |
| TC-bf6d3f2d | Invoke-Bump WhatIf | validates version ordering even with WhatIf |  |
| TC-9575b9dd | Invoke-Bump WhatIf | accepts the next preview version with WhatIf |  |

#### [ScriptAnalyzerRules.Tests.ps1](../../tests/tools/ScriptAnalyzerRules.Tests.ps1)

| ID | Target | Purpose | Inputs |
| --- | --- | --- | --- |
| TC-3352e164 | PSWinUtil PSScriptAnalyzer rules | warns for line continuations without matching comments or strings |  |
| TC-cf7e2cbd | PSWinUtil PSScriptAnalyzer rules | warns when control-flow nesting exceeds three levels |  |
| TC-5f5300ea | PSWinUtil PSScriptAnalyzer rules | measures nested functions separately |  |
