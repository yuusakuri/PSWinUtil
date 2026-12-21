BeforeAll {
    . (Join-Path -Path $PSScriptRoot -ChildPath '../UnitTestBootstrap.ps1')
}

Describe 'dev installers' {
    It 'uses the expected package in <Installer>' -TestCases @(
        @{ Installer = 'Install-WUShellCheck'; PackageId = 'koalaman.shellcheck' }
        @{ Installer = 'Install-WUShfmt'; PackageId = 'mvdan.shfmt' }
        @{ Installer = 'Install-WUFd'; PackageId = 'sharkdp.fd' }
        @{ Installer = 'Install-WURipgrep'; PackageId = 'BurntSushi.ripgrep.MSVC' }
        @{ Installer = 'Install-WUCodex'; PackageId = 'OpenAI.Codex' }
        @{ Installer = 'Install-WUGraphviz'; PackageId = 'Graphviz.Graphviz' }
        @{ Installer = 'Install-WUGoogleJapaneseInput'; PackageId = 'Google.JapaneseIME' }
        @{ Installer = 'Install-WUPnpm'; PackageId = 'pnpm.pnpm' }
        @{ Installer = 'Install-WURust'; PackageId = 'Rustlang.Rustup' }
        @{ Installer = 'Install-WUSqlite'; PackageId = 'SQLite.SQLite' }
        @{ Installer = 'Install-WUVisualStudioCode'; PackageId = 'Microsoft.VisualStudioCode' }
        @{ Installer = 'Install-WUSourceTree'; PackageId = 'Atlassian.Sourcetree' }
        @{ Installer = 'Install-WUAntigravity'; PackageId = 'Google.Antigravity' }
        @{ Installer = 'Install-WUAntigravityIde'; PackageId = 'Google.AntigravityIDE' }
        @{ Installer = 'Install-WUFlaUInspect'; PackageId = 'FlaUI.FlaUInspect' }
        @{ Installer = 'Install-WUCuda'; PackageId = 'Nvidia.CUDA' }
        @{ Installer = 'Install-WUOpenSsl'; PackageId = 'ShiningLight.OpenSSL.Light' }
        @{ Installer = 'Install-WUNuGet'; PackageId = 'Microsoft.NuGet' }
        @{ Installer = 'Install-WUGitVersion'; PackageId = 'GitTools.GitVersion' }
        @{ Installer = 'Install-WUDotNetFrameworkDeveloperPack'; PackageId = 'Microsoft.DotNet.Framework.DeveloperPack_4' }
        @{ Installer = 'Install-WUTortoiseSvn'; PackageId = 'TortoiseSVN.TortoiseSVN' }
        @{ Installer = 'Install-WUPowerShell'; PackageId = 'Microsoft.PowerShell' }
        @{ Installer = 'Install-WUCursor'; PackageId = 'Anysphere.Cursor' }
        @{ Installer = 'Install-WUAutoHotkey'; PackageId = 'AutoHotkey.AutoHotkey' }
        @{ Installer = 'Install-WUOpenCode'; PackageId = 'Anomaly.OpenCode' }
    ) {
        Mock -CommandName Install-WUWingetPackage -ModuleName PSWinUtil -MockWith {}

        & $Installer -WhatIf -Confirm:$false

        Should -Invoke -CommandName Install-WUWingetPackage -ModuleName PSWinUtil -Exactly -Times 1 -ParameterFilter {
            $Id -eq $PackageId -and $WhatIf -and -not $Confirm
        }
    }
}
