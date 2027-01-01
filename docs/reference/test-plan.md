# Test plan for PSWinUtil

English | [日本語](test-plan.ja.md)

| Item | Value |
| --- | --- |
| Document number | PSWINUTIL-TP |
| Version | 1.1 |
| Status | Draft |
| Issuer | PSWinUtil maintainer |
| Owner | PSWinUtil maintainer |

## 1 Introduction

### 1.1 Scope

This plan applies to the unit tests and integration tests of PSWinUtil, built from `src/PSWinUtil`, and of `dev.ps1` and `tools/`, in the revision that contains this plan.

### 1.2 Parent documents

The parent documents are listed in [Table 1](#table-1).

<a id="table-1"></a>Table 1 – Parent documents

| Document number | Name |
| --- | --- |
| – | [How PSWinUtil separates source, distribution, and tests](../explanation/architecture.md) |
| – | [Contributing: Development commands](../../CONTRIBUTING.md#development-commands) |
| – | [Command reference](commands.md) |

### 1.3 Terms and definitions

The main terms used in this plan are defined in [Table 2](#table-2).

<a id="table-2"></a>Table 2 – Terms and definitions

| Term | Definition |
| --- | --- |
| Fake | A replacement that holds state instead of the real thing, so that a test can read the state back. Includes the fake `adb.exe` and the Docker mock that holds container state. |
| WhatIf | The common parameter that asks for a preview of an operation that makes changes. |
| Tidy | The test category that checks the built distribution, the manifest, public help, the command reference, and the pairing of English and Japanese documents. |

## 2 Test overview

### 2.1 Test objectives

The test objectives are given in [Table 3](#table-3).

<a id="table-3"></a>Table 3 – Test objectives

| Item | Value |
| --- | --- |
| Current situation | PSWinUtil exports commands that change Windows settings, files, the registry, and disks. One maintainer develops it, and CI verifies every pull request. |
| Objectives | Objective 1: Confirm that public commands change the Windows state, or return values, as their help describes.<br>Objective 2: Confirm that destructive operations change nothing outside the given target, and that `-WhatIf` changes nothing.<br>Objective 3: Confirm that values passed to external commands, downloads, and native APIs are correct. |
| Goals | At least one unit test or integration test calls every public command. All coverage criteria in [Table 13](#table-13) are met. Statement coverage of changed code is 90 % or higher. |

### 2.2 Test object

The test object is described in [Table 4](#table-4).

<a id="table-4"></a>Table 4 – Test object

| Item | Value |
| --- | --- |
| Name | PSWinUtil |
| Users | Windows PowerShell 5.1 users who configure Windows settings and development tools from scripts |
| Summary | A PowerShell module for Windows settings, environment variables, files, downloads, development tools, and USB disks |
| Development type | Modification |
| Changed parts | Different for each pull request. The changes in each pull request are tested. |

### 2.3 Test items

The test items are listed in [Table 5](#table-5).

<a id="table-5"></a>Table 5 – Test items

| Test item | Version | Summary | Priority | Reason |
| --- | --- | --- | --- | --- |
| Public commands | The revision that contains this plan | All public commands. The [test model specification](test-model.md#41-functions-under-test) groups them by function. | A | Users call them directly, and they change the Windows state. |
| Internal functions | The revision that contains this plan | Behavior reachable from public commands is tested through public commands. Only branches that public commands cannot reproduce are tested directly, with a comment in the test that gives the reason. | B | Tests of public commands cover most of them. |
| `dev.ps1`, `tools/` | The revision that contains this plan | Releases, versions, command reference generation, and the custom analyzer rules | B | Errors break releases and verification, but do not change the user's environment. |

### 2.4 Test scope

The test scope is given in [Table 6](#table-6).

<a id="table-6"></a>Table 6 – Test scope

| Function | Summary | Scope | Priority | Reason |
| --- | --- | --- | --- | --- |
| Public command functions | F01 to F13 in [test model specification 4.1](test-model.md#41-functions-under-test) | In scope | A or B, per function | Set by the priorities in the test model specification. |
| Writing to physical USB media | Commands such as `New-WUBootableUsbDisk` writing to physical USB media | Out of scope | – | CI cannot attach physical media. Virtual disks are tested instead. |
| Settings that only exist on physical Windows 11 25H2 devices | Setting locations that exist only in specific builds | Out of scope | – | CI runners cannot reproduce them. They are tracked in issues. |
| Availability of external services | Download sources and registries responding | Out of scope | – | PSWinUtil cannot control it. Tests with the `Network` tag check that downloads work. |

### 2.5 Test basis

The test basis is listed in [Table 7](#table-7).

<a id="table-7"></a>Table 7 – Test basis

| Document | Version | Notes |
| --- | --- | --- |
| English help of public commands in `docs/reference/commands/` (synopsis, parameters, examples) | The revision that contains this plan | No requirement IDs are assigned. Test names and test file names show the link to the test basis. |
| [CHANGELOG](../../CHANGELOG.md) | The revision that contains this plan | Added or changed behavior |
| Primary sources from Microsoft and each distributor | The version at the time of reference | Specifications of external commands, the registry, and distributed files |

### 2.6 Assumptions and constraints

- Tests run in Windows PowerShell 5.1.
- GitHub-hosted runners cannot start the Android emulator. Device operations are tested with fakes, and AVD creation and deletion with the real tools.
- Tests that use Machine scope, administrator rights, or virtual disks run only in disposable CI environments.

### 2.7 Stakeholders

The stakeholders are listed in [Table 8](#table-8).

<a id="table-8"></a>Table 8 – Stakeholders

| Role | Name or organization | Involvement in testing | Contact |
| --- | --- | --- | --- |
| Development lead and tester | PSWinUtil maintainer | Plans, writes, runs, and reviews tests | [GitHub issues](https://github.com/yuusakuri/PSWinUtil/issues) |
| Contributors | Pull request authors | Write tests for the behavior they change | Each pull request |
| Users | PSWinUtil users | Report defects | [GitHub issues](https://github.com/yuusakuri/PSWinUtil/issues) |

## 3 Communication

The communication methods are given in [Table 9](#table-9).

<a id="table-9"></a>Table 9 – Communication methods

| Content | Means | Timing |
| --- | --- | --- |
| Questions about the test basis | GitHub issues | Any time |
| Test status reports | CI results on the pull request | Each time the pull request is updated |
| Defect reports | GitHub issues (`bug` label) | Any time |
| Urgent contact | GitHub issues | Any time |

A defect is reported in an issue. The pull request that fixes it adds a confirmation test, and the issue is closed when the pull request is merged.

## 4 Risk register

### 4.1 Product risks

The product risks are listed in [Table 10](#table-10).

<a id="table-10"></a>Table 10 – Product risks

| Risk | Likelihood | Impact | Risk level | Mitigation |
| --- | --- | --- | --- | --- |
| A destructive operation (clearing a directory, Git reset and push, deleting credentials or user data, initializing a disk) changes something outside its target. | Medium | High | High | Run in temporary directories and temporary repositories, and check the state afterwards. Test that every destructive command rejects dangerous input such as a root or a junction, and supports `-WhatIf`. |
| The state changes even with `-WhatIf`. | Medium | High | High | Run commands that make changes with `-WhatIf`, and check that the registry, files, environment variables, or fake state do not change. |
| Arguments or standard input passed to external commands are broken (quotes, paths with spaces, BOM, an executable with the same name on PATH). | Medium | High | High | Test with fake executables that record the arguments and standard input bytes they receive. |
| A downloaded file is tampered with or cut off. | Low | High | Medium | Test with a local HTTP server that a SHA-256 mismatch places nothing, and that resuming and failures work. |
| A distributor changes its URL, asset name, or catalog format. | High | Medium | High | Tests with the `Network` tag check that files can be downloaded from the real distributors. |
| Differences between Windows scopes (Process, User, Machine) are confused. | Medium | Medium | Medium | Separate integration tests by scope, and test Machine scope in CI. |
| The location of a setting changes between Windows builds. | Medium | Medium | Medium | Check registry values in integration tests, and track settings that only physical devices can confirm in issues. |

### 4.2 Project risks

The project risks are listed in [Table 11](#table-11).

<a id="table-11"></a>Table 11 – Project risks

| Risk | Likelihood | Impact | Response |
| --- | --- | --- | --- |
| There is one maintainer, so reviews are not very independent. | High | Medium | Require tests and static analysis in CI, and get an automated review on every pull request. |
| Network tests fail for external reasons. | Medium | Low | Keep network tests out of the default tests. When one fails, find out whether the distributor changed or the failure is temporary before fixing it. |

## 5 Test approach

### 5.1 Test levels and test types

The test levels are unit tests (`tests/unit`) and integration tests with Windows, external commands, and local servers (`tests/integration`). Distribution checks (`tests/tidy`) and development tool tests (`tests/tools`) are added.

The test types are given in [Table 12](#table-12).

<a id="table-12"></a>Table 12 – Test types

| Test type | What is checked | In scope |
| --- | --- | --- |
| Functional testing | Results and state changes described in the help | ○ |
| Compatibility testing | Interaction with external commands, Windows APIs, and distributors | ○ |
| Reliability testing | Failures of external commands, interrupted downloads, states that are already applied | ○ |
| Security testing | Rejection of destructive operations, checksums, passing credentials | ○ |
| Maintainability testing | Static analysis, formatting, distribution layout, pairing of English and Japanese documents | ○ |
| Confirmation testing | Preventing fixed defects from coming back | ○ |
| Regression testing | All tests run on every pull request | ○ |

### 5.2 Test techniques and coverage criteria

The test techniques and coverage criteria are given in [Table 13](#table-13).

<a id="table-13"></a>Table 13 – Test techniques and coverage criteria

| Target | Test technique | Coverage criterion |
| --- | --- | --- |
| Parameters with a numeric range (`ValidateRange`, prefix length, timeouts, and so on) | Boundary value analysis | All boundary values of 2-value BVA |
| Kinds of input (paths, URIs, names, scopes) | Equivalence partitioning | All equivalence partitions, including invalid partitions |
| Behavior that depends on the existing state and parameters (skipping or reinstalling, overwriting or not) | Decision table testing | All rules |
| Stateful operations (aborting and continuing Git cherry-pick and rebase, the ADB server, starting the emulator) | State transition testing | 100 % valid transitions coverage |
| `-WhatIf` on commands that make changes | Equivalence partitioning | All commands that make changes |
| Changed code | White-box testing | Statement coverage of 90 % or higher |

### 5.3 Test perspective policy

The priorities of the test perspectives are given in [Table 14](#table-14).

<a id="table-14"></a>Table 14 – Priorities of test perspectives

| Test perspective (function element) | Priority | Reason |
| --- | --- | --- |
| Safety of destructive operations | A | Lost data cannot be recovered. |
| `-WhatIf` changes nothing | A | Users trust the preview to decide whether to run a command. |
| Passing values to external commands | A | A broken value can make an external command succeed with a different meaning. |
| Function behavior | B | Tested for every public command. |
| Input validation | B | Invalid input is stopped before it reaches an external command. |
| Idempotence | B | Commands run repeatedly as configuration scripts. |
| Behavior on failure | B | Confirms that no partial state is left behind. |
| Environment differences | C | Limited to what CI and development machines can check. |

The symbols used in the test map are given in [Table 15](#table-15).

<a id="table-15"></a>Table 15 – Test map symbols

| Symbol | Meaning |
| --- | --- |
| A | Test thoroughly. |
| B | Test with a standard amount of tests. |
| C | Test minimally. |
| – | Not applicable. The reason is given in the notes. |

### 5.4 Test deliverables

Test code replaces the test case specification ([test documentation guidelines 2.2](https://github.com/yuusakuri/dev-rules/blob/main/guidelines/documentation/test-documentation-guidelines.md#22-テストコード及び自動テストの実行記録の利用)). Each `It` block names the behavior it checks. The Pester NUnit XML that CI outputs and the workflow run records replace the test log.

The test deliverables are listed in [Table 16](#table-16).

<a id="table-16"></a>Table 16 – Test deliverables

| Deliverable | When it is created |
| --- | --- |
| [Test model specification](test-model.md) | When the function groups or test perspectives change |
| Test code (`tests/`) | When behavior is added or changed |
| Pester NUnit XML and coverage reports | Each time the tests run |

### 5.5 Entry, exit, suspension, and resumption criteria

The entry, exit, suspension, and resumption criteria are given in [Table 17](#table-17).

<a id="table-17"></a>Table 17 – Entry, exit, suspension, and resumption criteria

| Criterion | Condition |
| --- | --- |
| Entry | `.\dev.ps1 build` succeeds and the required modules load. |
| Exit | `.\dev.ps1 verify` and every CI job succeed. At least one unit test or integration test calls every public command. Statement coverage of changed code is 90 % or higher. |
| Suspension | The build or module import fails. |
| Resumption | The build and module import succeed. |

### 5.6 Test independence

The maintainer both develops and tests, so tests are not written independently of development. CI's required checks and the automated review of every pull request make up for the lack of independence.

### 5.7 Pass and fail criteria

The criteria for test results are given in [Table 18](#table-18).

<a id="table-18"></a>Table 18 – Criteria for test results

| Test result | Meaning | Example |
| --- | --- | --- |
| Pass | The actual result matched the expected result. | All Pester assertions succeeded. |
| Fail | The actual result did not match the expected result. | One or more Pester assertions failed. |
| Blocked | Running the test was postponed for a reason. | Skipped because an environment condition is not met. The test states the reason, and the result is not counted as a pass or a fail. |
| NT | Not tested. | Tests with the `Network` tag, which the default verification does not run |

The severity of defects is given in [Table 19](#table-19).

<a id="table-19"></a>Table 19 – Defect severity

| Severity | Description |
| --- | --- |
| A | User data or Windows state is lost or broken outside the given target. |
| B | A command does not behave as its help describes, but no data is lost. |
| C | An error in output, messages, or documentation that does not affect behavior. |

### 5.8 Confirmation and regression testing

The conditions for confirmation and regression testing are given in [Table 20](#table-20).

<a id="table-20"></a>Table 20 – Conditions for confirmation and regression testing

| Test type | When | Scope |
| --- | --- | --- |
| Confirmation testing | When a pull request that fixes a defect is opened | Add a test that reproduces the defect, and confirm that it fails before the fix and passes after it. |
| Regression testing | When a pull request is opened or updated | All tests in `.\dev.ps1 verify`. The scope is not narrowed by impact analysis. |

### 5.9 Metrics

The metrics collected are listed in [Table 21](#table-21).

<a id="table-21"></a>Table 21 – Metrics

| Metric | Data needed |
| --- | --- |
| Number and results of tests | Pester NUnit XML |
| Code coverage | The JaCoCo report from `.\dev.ps1 test unit -Coverage`. Used to check the statement coverage of changed code and to find untested branches. |
| Defects per function | Issues with the `bug` label |

### 5.10 Test data requirements

The test data requirements are given in [Table 22](#table-22).

<a id="table-22"></a>Table 22 – Test data requirements

| Test data | Description | Owner | Period needed | Initialization | Retention or disposal |
| --- | --- | --- | --- | --- | --- |
| Temporary files and directories | Files created in Pester's `TestDrive` | Test author | While the test runs | Created anew for each test. | Pester deletes them in cleanup. |
| Temporary repositories | Repositories for testing Git operations | Test author | While the test runs | Created in test setup. | Deleted in test cleanup. |
| Local HTTP servers and fake executables | Stand-ins for downloads and external commands. Fake executables are compiled during the test. | Test author | While the test runs | Started or compiled in test setup. | Stopped or deleted in test cleanup. |
| User profile, registry, and environment variables | Settings changed after replacing them with test values | Test author | While the test runs | The values before the change are saved. | Restored in test cleanup. |

### 5.11 Test environment requirements

The test environment requirements are given in [Table 23](#table-23).

<a id="table-23"></a>Table 23 – Test environment requirements

| Test environment item | Description | Owner | Period needed |
| --- | --- | --- | --- |
| Windows PowerShell 5.1 | The PowerShell that runs the tests | Person running the tests | Always |
| Pester and ModuleBuilder | Required modules prepared by `.\dev.ps1 setup` | Person running the tests | Always |
| GitHub Actions Windows runners | Tests that need CI or a disposable environment | PSWinUtil maintainer | Always |
| Android SDK and system images | Tests that create and delete AVDs | PSWinUtil maintainer | While tests with the `Android` tag run |

The test procedures are listed in [Table 24](#table-24).

<a id="table-24"></a>Table 24 – Test procedures

| Test procedure ID | Purpose | Start | Tests run | Finish |
| --- | --- | --- | --- | --- |
| TP-01 | Run the normal tests. | Prepare the required modules as described in [Contributing: Development commands](../../CONTRIBUTING.md#development-commands), then run `.\dev.ps1 verify`. | Tests except those with the `Online` and `Network` tags | Pester cleanup removes the test data. |
| TP-02 | Check interaction with external distributors. | Connect to the network and run `.\dev.ps1 test-network-integration`. | Tests with the `Network` tag | Pester cleanup removes temporary files. |
| TP-03 | Check interaction with the Android SDK and AVDs. | Prepare the SDK and system image as in the [Android AVD workflow](../../.github/workflows/android-avd.yml). | Tests with the `Android` tag | Cleanup removes the test AVD and environment settings. |
| TP-04 | Check Machine scope, automatic logon, keyboard layouts, and writing to virtual disks. | On a disposable runner in [Windows CI](../../.github/workflows/ci.yml), set the matching environment variables and run the tests. | Integration tests enabled by environment variables | Dismount the VHD and restore the settings. |
| TP-05 | Check the README installation commands under each execution policy. | On an administrator runner in [Windows CI](../../.github/workflows/ci.yml), set `PSWINUTIL_RUN_EXECUTION_POLICY_INTEGRATION` and run the tests. | `integration/InstallerExecutionPolicy` | Test cleanup restores the execution policy, Group Policy, and the user's module directory. |

## 6 Test activities and estimates

Test activities run as one flow in each pull request. The effort depends on the size of the change, so it is not estimated per activity.

The test activities and estimates are given in [Table 25](#table-25).

<a id="table-25"></a>Table 25 – Test activities and estimates

| Test activity | Work | Effort |
| --- | --- | --- |
| Test planning | Update this plan and the test model specification when function groups or test perspectives change. | Depends on the change. |
| Test analysis | Identify the test basis and test perspectives of the changed behavior. | Depends on the change. |
| Test design | Derive test conditions with the techniques in [Table 13](#table-13). | Depends on the change. |
| Test implementation | Write test code. | Depends on the change. |
| Test execution | Run `.\dev.ps1 verify` and CI. | CI run time |
| Test completion | Check the CI results and merge the pull request. | Depends on the change. |

## 7 Staffing

The staffing is given in [Table 26](#table-26).

<a id="table-26"></a>Table 26 – Staffing

| Role | Number | Skills needed | Additional staff | Training needed |
| --- | --- | --- | --- | --- |
| Maintainer (development, testing, and review) | 1 | Windows PowerShell 5.1, Pester, Windows settings | Not needed | Not needed |
| Contributors | Varies | Windows PowerShell 5.1, Pester | Not needed | Read [CONTRIBUTING.md](../../CONTRIBUTING.md). |

## 8 Schedule

Tests run on every pull request and before each release.

The schedule is given in [Table 27](#table-27).

<a id="table-27"></a>Table 27 – Schedule

| Test activity | Planned period | Milestone |
| --- | --- | --- |
| Test planning through test implementation | From opening to updating a pull request | Review requested on the pull request |
| Test execution | Each time a pull request is opened or updated | All CI jobs succeed |
| Test completion | Before the pull request is merged | Pull request merged |
| Pre-release testing | While following [RELEASING.md](../../RELEASING.md) | Release published |

## References

| Chapter | Reference | Summary |
| --- | --- | --- |
| All | [Dev-rules test plan template](https://github.com/yuusakuri/dev-rules/blob/main/templates/documentation/test-plan.md) | Gives the chapters and items of a test plan. |
| 5 | [Dev-rules testing guidelines](https://github.com/yuusakuri/dev-rules/blob/main/guidelines/software/testing-guidelines.md) | Defines test techniques, coverage criteria, and the use of test doubles. |
| 5 | [Dev-rules test documentation guidelines](https://github.com/yuusakuri/dev-rules/blob/main/guidelines/documentation/test-documentation-guidelines.md) | Defines when test code can serve as the test case specification. |

## Revision history

| Version | Date | Changes |
| --- | --- | --- |
| 1.0 | 2026-12-26 | First version. Replaced the test case specification with test code, and moved the test procedures into this plan. |
| 1.1 | 2027-01-01 | Added 2.2 to 2.7, chapter 3, 5.6, 5.8, and chapters 6 to 8 to match the Dev-rules template. Added the statement coverage of changed code to the goals and exit criteria. Added the English version. |
