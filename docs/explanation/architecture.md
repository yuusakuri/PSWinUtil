# How PSWinUtil separates source, distribution, and tests

English | [日本語](architecture.ja.md)

PSWinUtil separates its PowerShell source, compiled native interoperability, and built distribution. Development commands build and verify the distribution used by module consumers.

## Source and distribution

`src/PSWinUtil/Public/` contains public commands. Their help is written in English and Japanese in `docs/reference/commands/`. `src/PSWinUtil/Private/` contains internal functions that support those commands.

ModuleBuilder combines the source into the distribution under `output/PSWinUtil`. The distribution contains the module manifest, script module, compiled assembly, and runtime data. Module code is maintained in `src/`, and `dev.ps1 build` generates the distribution.

`dev.ps1 build` converts the help into one PowerShell help file per culture, `en-US/PSWinUtil-help.xml` and `ja-JP/PSWinUtil-help.xml`, so `Get-Help` selects the help for the PowerShell UI culture. `dev.ps1 docs` refreshes the syntax and parameters of the help from the built module and generates the command reference; `dev.ps1 verify` checks that the committed help and reference match the current build.

## Native interoperability

`src/PSWinUtil.Native/` provides compiled interoperability with Windows APIs. PowerShell commands use this assembly for operations that require native access. The module manifest declares the assembly required when loading the distribution.

## Windows and external applications

Public commands configure Windows or invoke external applications. Some public commands configure PowerShell session behavior in addition to Windows and external applications. These behaviors are implemented through the module's public commands and are verified against the built distribution.

Each public command's help describes its inputs, outputs, and behavior.

## Tests against the built distribution

Tests follow the [testing guidelines](https://github.com/yuusakuri/dev-rules/blob/main/guidelines/software/testing-guidelines.md). The [test plan](../reference/test-plan.md) defines their scope and coverage.

Tests import the generated manifest from `output/PSWinUtil`. Behavior tests are in `tests/unit/` and `tests/integration/`. The tidy checks in `tests/tidy/` verify the distribution, manifest, assembly loading, public parameter conventions, public command help, generated command reference, and the pairing of English and Japanese documents. Tests in `tests/tools/` check `dev.ps1` and the custom analyzer rules in `tools/` rather than the module.

`dev.ps1 verify` checks the source, formatting, analysis, build output, import, command reference, and tests that do not require external network access. Integration tests requiring external services carry the `Network` tag and run with `dev.ps1 test-network-integration`; loopback HTTP and TCP tests run in normal verification.

Machine environment and PATH tests require administrator privileges. Autologon and keyboard layout tests retain their explicit opt-in environment variables. Skipped tests are reported separately from passed tests.
