# Contributing to PSWinUtil

Test PSWinUtil before submitting a pull request. After cloning the repository, you can build and test it by running development commands from its root in Windows PowerShell 5.1.

## Development environment

Development and verification require:

- Windows PowerShell 5.1 with the `Desktop` edition.
- Git.
- .NET SDK 8.0 or later.

Integration tests exercise machine-level Windows configuration. Use a disposable environment and an elevated Windows PowerShell session when running them.

## Setup

Clone the repository and install the pinned development modules for the current user. `dev.ps1 setup` installs the versions declared in `build.requirements.psd1` from PowerShell Gallery:

```powershell
git clone https://github.com/yuusakuri/PSWinUtil.git
Set-Location -Path '.\PSWinUtil'
powershell.exe -ExecutionPolicy Bypass -File '.\dev.ps1' setup
```

## Development workflow

Follow the [Git guidelines](https://github.com/yuusakuri/dev-rules/blob/main/guidelines/development/git-guidelines.md) for branch names, commits, pull requests, reviews, and merging.

This repository uses `master` as its default branch. Create a focused branch from the latest `master` branch.

```powershell
git switch master
git pull --ff-only
git switch -c 'fix/describe-the-change'
```

## Source files

Implement exported commands in `src/PSWinUtil/Public/` and internal functions in `src/PSWinUtil/Private/`, with one function per file. Put behavior tests in `tests/unit/` or `tests/integration/`. Put checks for the distribution, manifest, public help, and generated documentation in `tests/tidy/`, and tests of `dev.ps1` and `tools/` in `tests/tools/`. The [architecture explanation](docs/explanation/architecture.md) describes the build output and each test suite. Name each test `It` after the behavior it checks: the tests are the test-case specification. The [test plan](docs/reference/test-plan.md) and the [test model](docs/reference/test-model.md) describe the risks, techniques, and coverage criteria they follow.

Commands that change the system declare `SupportsShouldProcess`, so users get `-WhatIf` and `-Confirm`. Use one of these two forms:

- A command that only calls another command, such as a WinGet package wrapper, passes `-WhatIf` and `-Confirm` through: `$shouldProcessParameters = Select-WUBoundParameter -BoundParameters $PSBoundParameters -Name 'WhatIf', 'Confirm'`, then `@shouldProcessParameters`.
- A command that does more than one step calls `$PSCmdlet.ShouldProcess()` once before the first change, then calls the commands inside it with `-WhatIf:$false -Confirm:$false`, so the user is asked only once.

To ask the user a yes-or-no question outside `-Confirm`, use `Confirm-WUAction`, which uses the host's choice prompt with No as the default.

## Development commands

`dev.ps1` provides the same verification entry points locally and in CI. Running it without a command displays its usage.

| Command | Result |
| --- | --- |
| `.\dev.ps1 setup` | Installs the development modules pinned in `build.requirements.psd1` for the current user. |
| `.\dev.ps1 format` | Formats PowerShell source files with the repository settings. |
| `.\dev.ps1 analyze` | Runs PSScriptAnalyzer with the repository settings. |
| `.\dev.ps1 lint` | Checks formatting and runs static analysis. |
| `.\dev.ps1 build` | Builds the PowerShell module, native assembly, and test-support assemblies into `output/`. |
| `.\dev.ps1 import` | Imports the previously built module into the current Windows PowerShell session. |
| `.\dev.ps1 docs` | Builds the module, refreshes the syntax and parameters of the command help sources, and generates the command references. |
| `.\dev.ps1 docs check` | Builds the module and checks that the command help sources and the command references match it. |
| `.\dev.ps1 test unit` | Builds the module and runs unit tests. |
| `.\dev.ps1 test integration` | Builds the module and runs Windows integration tests. |
| `.\dev.ps1 test tidy` | Builds the module and runs tidy checks. |
| `.\dev.ps1 test tools` | Runs the tests of the development script and the custom analyzer rules. |
| `.\dev.ps1 test all` | Builds the module and runs unit and integration tests, tidy checks, and tool tests, excluding cases tagged `Online` or `Network`. |
| `.\dev.ps1 test unit -Coverage` | Also measures which commands of the built module the tests run, and writes a JaCoCo report to `TestResults/coverage.xml`. Use it to find untested branches of the code you change. |
| `.\dev.ps1 test-network-integration` | Builds the module and runs opt-in integration tests against network services. |
| `.\dev.ps1 verify` | Checks source, formatting, analysis, build output, import, the command reference, and tests that do not require network services. |
| `.\dev.ps1 ci` | Runs the same verification as `verify`. |

The analyzer also reports warnings for backtick line continuations and control-flow nesting deeper than three levels per function. All analyzer findings, including these style warnings, fail verification.

Version preparation and publication commands are described in [Releasing](RELEASING.md).

Build the current source and import the generated module:

```powershell
.\dev.ps1 build
.\dev.ps1 import
Get-Command -Module 'PSWinUtil'
```

## Code and documentation conventions

Follow the [Windows PowerShell module development guidelines](https://github.com/yuusakuri/dev-rules/blob/main/guidelines/implementation/windows-powershell-module-guidelines.md).

### Command help

Write the help of each exported command in `docs/reference/commands/`, not as comment-based help in `src/PSWinUtil/Public/`. Each command has an English file `<Command>.md` and a Japanese file `<Command>.ja.md` in the PlatyPS Markdown format. `dev.ps1 build` converts them into `en-US/PSWinUtil-help.xml` and `ja-JP/PSWinUtil-help.xml` in the module, so `Get-Help` shows the help in the language of the PowerShell UI culture, and in English for any other culture.

After adding or removing an exported command, or changing its parameters, run `docs` in Windows PowerShell 5.1:

```powershell
.\dev.ps1 docs
```

The command refreshes the syntax and parameters of both help files, creates the files of a new command with `{{ ... }}` placeholders, removes the files of a removed command, and regenerates `docs/reference/commands.md` and `docs/reference/commands.ja.md`. Replace every placeholder in both languages, and write the same examples in both files. Only the text of the Japanese file is translated: its example code, input and output types, and related links must match the English file. `dev.ps1 verify` checks that the help sources and references match the current build, and that no placeholder or untranslated text remains.

Write `README.md` and every document in `docs/` in both English and Japanese:

- Name the English file `name.md` and the Japanese file `name.ja.md`, in the same directory.
- Put a language line right after the title: `English | [日本語](name.ja.md)` in the English file, and `[English](name.md) | 日本語` in the Japanese file.
- Change both files in the same pull request.

The command help files in `docs/reference/commands/` follow the same pairing without a language line, because PlatyPS owns their layout. The tidy tests check that every document has both files, that the language lines link to each other, and that relative links point to existing files.

## Verification

Run the complete repository verification before submitting a pull request:

```powershell
powershell.exe -ExecutionPolicy Bypass -File '.\dev.ps1' verify
```

## Pull requests

Push the branch and open a pull request into `master`, then complete every section of the [pull request template](.github/PULL_REQUEST_TEMPLATE.md).
