# How PSWinUtil separates source, distribution, and tests

English | [日本語](architecture.ja.md)

## Source and distribution

`src/PSWinUtil/Public/` contains public commands. Their help is written in English and Japanese in `docs/reference/commands/`. `src/PSWinUtil/Private/` contains internal functions that support those commands.

`dev.ps1 build` uses ModuleBuilder to combine the source into the distribution under `output/PSWinUtil`. The distribution contains the module manifest, script module, compiled assembly, and runtime data.

`dev.ps1 build` converts the help into one PowerShell help file per culture, `en-US/PSWinUtil-help.xml` and `ja-JP/PSWinUtil-help.xml`, so `Get-Help` selects the help for the PowerShell UI culture.

## Native interoperability

`src/PSWinUtil.Native/` provides compiled interoperability with Windows APIs. PowerShell commands use this assembly for operations that require native access. The module manifest declares the assembly required when loading the distribution.

## Tests against the built distribution

Tests follow the [testing guidelines](https://github.com/yuusakuri/dev-rules/blob/main/guidelines/software/testing-guidelines.md). The [test plan](../reference/test-plan.md) defines their scope and coverage.

Tests import the generated manifest from `output/PSWinUtil`. Behavior tests are in `tests/unit/` and `tests/integration/`. The tidy checks in `tests/tidy/` verify the distribution, manifest, assembly loading, public parameter conventions, public command help, generated command reference, and the pairing of English and Japanese documents. Tests in `tests/tools/` check `dev.ps1` and the custom analyzer rules in `tools/` rather than the module.

Integration tests requiring external services carry the `Network` tag and run with `dev.ps1 test-network-integration`. `dev.ps1 verify` runs the other tests, including the loopback HTTP and TCP tests.

Machine environment and PATH tests require administrator privileges. Autologon and keyboard layout tests retain their explicit opt-in environment variables. Skipped tests are reported separately from passed tests.
