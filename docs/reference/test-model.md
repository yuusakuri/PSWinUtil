# Test model specification for PSWinUtil

English | [日本語](test-model.ja.md)

| Item | Value |
| --- | --- |
| Document number | PSWINUTIL-TM |
| Version | 1.1 |
| Status | Draft |
| Issuer | PSWinUtil maintainer |
| Owner | PSWinUtil maintainer |

## 1 Introduction

### 1.1 Scope

This specification covers the public commands and development tools among the test items in the [test plan](test-plan.md). Test cases are written in test code ([test plan 5.4](test-plan.md#54-test-deliverables)). This specification only contains the function groups, perspectives, and per-technique models used to derive test cases.

### 1.2 Parent documents

The parent documents are listed in [Table 1](#table-1).

<a id="table-1"></a>Table 1 – Parent documents

| Document number | Name |
| --- | --- |
| PSWINUTIL-TP | [Test plan](test-plan.md) |
| – | [Command reference](commands.md) |

### 1.3 Terms and definitions

Terms follow [test plan 1.3](test-plan.md#13-terms-and-definitions).

## 2 Test objectives and priorities

As in [test plan 2.1](test-plan.md#21-test-objectives). Destructive operations, `-WhatIf`, and values passed to external commands have priority.

## 3 Excerpt of the test approach

The test techniques and coverage criteria are given in [Table 2](#table-2). The table contains the rows of [test plan 5.2](test-plan.md#52-test-techniques-and-coverage-criteria) that relate to the models in this specification.

<a id="table-2"></a>Table 2 – Test techniques and coverage criteria

| Target | Test technique | Coverage criterion |
| --- | --- | --- |
| Parameters with a numeric range | Boundary value analysis | All boundary values of 2-value BVA |
| Kinds of input (paths, URIs, names, scopes) | Equivalence partitioning | All equivalence partitions, including invalid partitions |
| Behavior that depends on the existing state and parameters | Decision table testing | All rules |
| Stateful operations | State transition testing | 100 % valid transitions coverage |
| `-WhatIf` on commands that make changes | Equivalence partitioning | All commands that make changes |

## 4 Test model

### 4.1 Functions under test

The functions under test are listed in [Table 3](#table-3). The notes give the main test files.

<a id="table-3"></a>Table 3 – Functions under test

| Function ID | Function | Priority | Notes |
| --- | --- | --- | --- |
| F01 | Environment variables and `PATH` | A | `integration/*EnvironmentVariable.*`, `integration/PathEnvironmentVariable.*`, `unit/PathEnvironment` |
| F02 | Registry and Windows settings (Windows 11, IME, keyboard, automatic logon, startup) | B | `integration/RegistrySettingCommands`, `integration/Windows11Settings`, `unit/WindowsPreferenceSettings`, `unit/GoogleJapaneseInputSettings`, `*/KeyboardRemapping`, `*/WindowsAutoLogon`, `*/StartupEntry` |
| F03 | Files, directories, and archives | A | `integration/DirectoryOperations`, `integration/ArchiveExtraction`, `unit/ArchiveAndDirectory`, `integration/FileTreeContent`, `integration/ContentCommand*` |
| F04 | Downloads | A | `integration/HttpFileDownload`, `integration/HttpDownloadResponses`, `integration/DownloadResponseServer` |
| F05 | Installing packages, tools, and fonts | B | `unit/WingetInstallers`, `unit/ConfiguredInstallers`, `unit/Install*`, `unit/*Installers`, `integration/UserFontResource` |
| F06 | Git | A | `integration/GitOperations` |
| F07 | Android SDK, emulator, and devices | B | `unit/Android*`, `unit/InstallAndroid*`, `unit/NewAndroidEmulator`, `integration/NewAndroidEmulator`, `integration/AndroidScreenshot` |
| F08 | Docker and JFrog | B | `unit/DockerCommands`, `unit/DockerContainerCommands`, `integration/DockerDaemon`, `integration/DockerLogin` |
| F09 | Network, certificates, and SSH | A | `unit/NetworkSettings`, `unit/UserDataRemoval`, `integration/SshKey`, `integration/RuntimeCertificateSettings`, `integration/TcpPort` |
| F10 | USB disks and boot media | A | `unit/UsbDisk`, `unit/UsbDiskImage`, `integration/UsbDiskImageVirtualDisk` |
| F11 | Windows Update | B | `unit/WindowsUpdateCommands` |
| F12 | Common foundation (running external commands, quoting arguments, confirmation, encoding) | A | `integration/NativeCommand`, `unit/CommandLineArgument`, `unit/ConfirmAction`, `unit/NativeEncodingAndAndroid` |
| F13 | Development tools, distribution, and installer | B | `tools/*`, `tidy/*`, `unit/Installer`, `integration/InstallerExecutionPolicy` |

### 4.2 Test perspectives

The test perspectives are listed in [Table 4](#table-4).

<a id="table-4"></a>Table 4 – Test perspectives

| Perspective ID | Function element | Angle | Test parameters | Check points | Priority |
| --- | --- | --- | --- | --- | --- |
| V01 | Commands that make changes | Function behavior | Normal input | Files, registry, environment variables, or fake state after the run | B |
| V02 | Parameters | Input validation | Boundary values, invalid formats, values that look like options | Rejected, and nothing changes | B |
| V03 | Commands that make changes | Preview | `-WhatIf` | The state does not change | A |
| V04 | Installation and configuration | Idempotence | A state that is already applied | Running again changes nothing, or reinstalls only when asked | B |
| V05 | External commands and downloads | Behavior on failure | Exit codes, interrupted responses, checksum mismatches | Reports an error and leaves no partial files | B |
| V06 | External commands | Passing values | Paths with spaces, symbols, standard input, executables with the same name | Arguments and standard input bytes received | A |
| V07 | Destructive operations | Safety | Roots, junctions, ranges that include the target itself, URIs with credentials | Rejected, and nothing outside the target changes | A |
| V08 | Scopes and architectures | Environment differences | Process, User, Machine, x64, ARM64 | Only the given scope and architecture are affected | C |

### 4.3 Test map

The test map is given in [Table 5](#table-5). The symbols follow Table 15 in [test plan 5.3](test-plan.md#53-test-perspective-policy).

<a id="table-5"></a>Table 5 – Test map

| Function ID | Function priority | V01 | V02 | V03 | V04 | V05 | V06 | V07 | V08 | Notes |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| F01 | A | A | A | A | A | B | – | B | A | Uses no external commands. |
| F02 | B | B | A | A | B | C | – | – | C | Has no external commands or destructive operations. |
| F03 | A | A | A | A | B | A | B | A | – | Has no scopes. |
| F04 | A | A | B | A | B | A | – | B | – | Uses no external commands. Has no scopes. |
| F05 | B | B | B | A | A | B | B | B | C | |
| F06 | A | A | B | A | B | B | A | A | – | Has no scopes. |
| F07 | B | B | A | A | A | B | A | B | – | Device operations are tested with fakes, and AVDs with the real tools. |
| F08 | B | B | B | A | – | B | A | – | – | Has no idempotence or destructive operations. |
| F09 | A | A | A | A | B | B | B | A | – | |
| F10 | A | A | A | A | – | A | B | A | – | Physical media are out of scope. Tested with virtual disks. |
| F11 | B | B | B | A | B | B | – | – | – | |
| F12 | A | A | A | B | – | A | A | – | – | |
| F13 | B | A | B | B | B | B | – | – | – | |

### 4.4 Function behavior checks

The functional requirements and checks for perspective V01 are written in the `Describe` and `It` blocks of each test file. Each `It` name states the condition and the result, in the form "does X when Y" or "does not do X".

### 4.5 Test models per technique

The test models per technique are listed in [Table 6](#table-6).

<a id="table-6"></a>Table 6 – Test models per technique

| Test model ID | Function ID | Perspective ID | Priority | Test technique | Test model |
| --- | --- | --- | --- | --- | --- |
| TM-01 | F09 | V02 | A | Boundary value analysis (2-value BVA) | IPv4 prefix length: invalid −1 or less and 33 or more, valid 0 to 32. Boundary values 0, 32, 33 and representative values 1, 24 (`unit/NetworkSettings`). |
| TM-02 | F07 | V02 | A | Boundary value analysis (2-value BVA) | `Wait-WUAndroidDevice -TimeoutSeconds`: valid 1 to 86400. Boundary values 0, 1, 86400, 86401 (`unit/AndroidDeviceCommands`). |
| TM-03 | F02 | V02 | A | Boundary value analysis (2-value BVA) | Both ends of each range, and the values just outside them, for keyboard repeat, pointer speed, wheel scroll lines, and automatic lock and sleep times (`unit/WindowsPreferenceSettings`). |
| TM-04 | F05, F07 | V04 | A | Decision table testing | Conditions: already installed or not, version given or not. Actions: skip, install, force reinstall. All 4 rules (`unit/AndroidDeviceCommands`, `unit/QueryAndSdkComponentCommands`). |
| TM-05 | F03 | V07 | A | Equivalence partitioning | Targets of `Clear-WUDirectory` and `Merge-WUDirectory`: normal, hidden and read-only, junction, root, the target itself or inside it, a sibling whose name starts with the same text (`integration/DirectoryOperations`). |
| TM-06 | F06 | V01 | A | State transition testing | cherry-pick and rebase: start → conflict → abort, or resolve and continue → done. All valid transitions (`integration/GitOperations`). |
| TM-07 | F07 | V01 | B | State transition testing | ADB server: stopped → started → stopped → restarted. All valid transitions (`unit/AndroidDeviceCommands`). |
| TM-08 | All | V03 | A | Equivalence partitioning | Each command that makes changes is run with `-WhatIf`, and the state stays as before. `unit/WingetInstallers` finds and checks the installers that use winget automatically. |
| TM-09 | F08, F06 | V06 | A | Equivalence partitioning | Standard input encoding: console in UTF-8 (with BOM), and a code page other than UTF-8. The bytes docker.exe receives are UTF-8 without a BOM (`integration/DockerLogin`). Git accepts credential removal (`integration/GitOperations`). |
| TM-10 | F13 | V01 | A | Decision table testing | Conditions: the execution policy value (not set, Default, Restricted, AllSigned, RemoteSigned, Unrestricted, Bypass) and the scope that sets it (Group Policy, user, computer, window). Actions: installation completes, the module loads in a new window or not, and the warning shown (`unit/Installer`, `integration/InstallerExecutionPolicy`). |

## 5 Traceability

PSWinUtil does not assign requirement IDs. The test files in 4.1 and the command names in each test file's `Describe` show the link between functions and tests.

## References

| Chapter | Reference | Summary |
| --- | --- | --- |
| All | [Dev-rules test model specification template](https://github.com/yuusakuri/dev-rules/blob/main/templates/documentation/test-model-specification.md) | Gives the chapters and items of a test model specification. |

## Revision history

| Version | Date | Changes |
| --- | --- | --- |
| 1.0 | 2026-12-26 | First version. |
| 1.1 | 2027-01-01 | Added 1.3 and the table in chapter 3, and numbered the tables, to match the Dev-rules template. Added the English version. |
