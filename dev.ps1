[CmdletBinding(SupportsShouldProcess = $true)]
param(
    [Parameter(Position = 0)]
    [ValidateSet(
        'setup', 'format', 'analyze', 'lint', 'build', 'import', 'test', 'verify', 'ci',
        'bump', 'release', 'docs', 'test-online-integration', 'test-network-integration'
    )]
    [string]$Command,

    [Parameter(Position = 1)]
    [string]$Argument,

    [Parameter()]
    [string]$Branch,

    # Measures code coverage of the built module with the test command.
    [Parameter()]
    [switch]$Coverage
)

Set-StrictMode -Version 2.0
$ErrorActionPreference = 'Stop'

$repositoryRoot = $PSScriptRoot
$moduleSourceDirectory = Join-Path -Path $repositoryRoot -ChildPath 'src/PSWinUtil'
$buildConfigurationPath = Join-Path -Path $moduleSourceDirectory -ChildPath 'build.psd1'
$sourceManifestPath = Join-Path -Path $moduleSourceDirectory -ChildPath 'PSWinUtil.psd1'
$outputModuleDirectory = Join-Path -Path $repositoryRoot -ChildPath 'output/PSWinUtil'
$outputManifestPath = Join-Path -Path $outputModuleDirectory -ChildPath 'PSWinUtil.psd1'
$outputModulePath = Join-Path -Path $outputModuleDirectory -ChildPath 'PSWinUtil.psm1'
$outputLibraryDirectory = Join-Path -Path $outputModuleDirectory -ChildPath 'lib'
# C# build output, as the .NET artifacts output layout: artifacts/bin/<ProjectName>/<TargetFramework>/.
$artifactsBinDirectory = Join-Path -Path $repositoryRoot -ChildPath 'artifacts/bin'
$nativeProjectPathParameters = @{
    Path = $repositoryRoot
    ChildPath = 'src/PSWinUtil.Native/PSWinUtil.Native.csproj'
}
$nativeProjectPath = Join-Path @nativeProjectPathParameters
$fakeHttpServerProjectPathParameters = @{
    Path = $repositoryRoot
    ChildPath = 'tests/PSWinUtil.FakeHttpServer/PSWinUtil.FakeHttpServer.csproj'
}
$fakeHttpServerProjectPath = Join-Path @fakeHttpServerProjectPathParameters
$fakeCommandProjectPathParameters = @{
    Path = $repositoryRoot
    ChildPath = 'tests/PSWinUtil.FakeCommand/PSWinUtil.FakeCommand.csproj'
}
$fakeCommandProjectPath = Join-Path @fakeCommandProjectPathParameters
$formatterSettingsPath = Join-Path -Path $repositoryRoot -ChildPath 'PSScriptFormatterSettings.psd1'
$analyzerSettingsPath = Join-Path -Path $repositoryRoot -ChildPath 'PSScriptAnalyzerSettings.psd1'
$analyzerRulesPath = Join-Path -Path $repositoryRoot -ChildPath 'tools/PSScriptAnalyzerRules.psm1'
$requirementsPath = Join-Path -Path $repositoryRoot -ChildPath 'build.requirements.psd1'
$commandReferencePath = Join-Path -Path $repositoryRoot -ChildPath 'docs/reference/commands.md'
$commandHelpDirectory = Join-Path -Path $repositoryRoot -ChildPath 'docs/reference/commands'
# Fixed text of each help culture. It is UTF-8 JSON because Windows PowerShell 5.1 reads dev.ps1 as ANSI.
$commandHelpTextPath = Join-Path -Path $repositoryRoot -ChildPath 'tools/CommandHelpText.json'
# Help cultures and the suffix of their PlatyPS Markdown files, as the English and Japanese document pairs.
$commandHelpCultures = [ordered]@{
    'en-US' = '.md'
    'ja-JP' = '.ja.md'
}
$testCaseSpecificationPath = Join-Path -Path $repositoryRoot -ChildPath 'docs/reference/test-cases.md'
# Fixed text of the test case specification and the Japanese test names, in UTF-8 JSON for the same reason.
$testCaseTextPath = Join-Path -Path $repositoryRoot -ChildPath 'tools/TestCaseText.json'
$testCaseNamePath = Join-Path -Path $repositoryRoot -ChildPath 'tools/TestCaseNames.ja.json'
$testCaseSuites = @('unit', 'integration', 'tidy', 'tools')
$testCaseTranslationPlaceholder = '{{ Translate }}'

function Write-WUDevUsage {
    Write-Output -InputObject @'
Usage:
  .\dev.ps1 setup
  .\dev.ps1 format
  .\dev.ps1 analyze
  .\dev.ps1 lint
  .\dev.ps1 build
  .\dev.ps1 import
  .\dev.ps1 docs
  .\dev.ps1 docs check
  .\dev.ps1 test unit
  .\dev.ps1 test integration
  .\dev.ps1 test tidy
  .\dev.ps1 test all
  .\dev.ps1 test-online-integration
  .\dev.ps1 verify
  .\dev.ps1 ci
  .\dev.ps1 bump 1.2.3
  .\dev.ps1 release <merge-commit> -Branch release/1.2.3
'@
}

$isDotSourced = $MyInvocation.InvocationName -eq '.'

if ([string]::IsNullOrWhiteSpace($Command) -and -not $isDotSourced) {
    Write-WUDevUsage
    exit 0
}

if (-not (Test-Path -LiteralPath $requirementsPath -PathType Leaf)) {
    throw "Development module requirements were not found: $requirementsPath"
}

$requirements = Import-PowerShellDataFile -Path $requirementsPath

function Import-RequiredModule {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$Name
    )

    if (-not $requirements.ContainsKey($Name)) {
        throw "A required development module is not pinned: $Name"
    }

    $requiredVersion = [string]$requirements[$Name]
    try {
        Import-Module -Name $Name -RequiredVersion $requiredVersion -Force -ErrorAction Stop
    } catch {
        throw "Run .\dev.ps1 setup to install $Name $requiredVersion before running this command. $($_.Exception.Message)"
    }
}

function Install-WUDevPowerShellGet {
    param(
        [Parameter(Mandatory)]
        [string]$Version
    )

    $availablePowerShellGet = Get-Module -Name 'PowerShellGet' -ListAvailable |
        Where-Object { $_.Version -eq [version]$Version }

    if ($availablePowerShellGet) {
        Import-Module -Name 'PowerShellGet' -RequiredVersion $Version -Force -ErrorAction Stop
    }

    if ($null -eq (Get-PSRepository -Name 'PSGallery' -ErrorAction Ignore)) {
        Register-PSRepository -Default -InstallationPolicy 'Trusted' -ErrorAction Stop
    } else {
        Set-PSRepository -Name 'PSGallery' -InstallationPolicy 'Trusted' -ErrorAction Stop
    }

    Install-PackageProvider -Name 'NuGet' -Scope 'CurrentUser' -Force -ErrorAction Stop | Out-Null

    if (-not $availablePowerShellGet) {
        PowerShellGet\Install-Module -Name 'PowerShellGet' -RequiredVersion $Version -Repository 'PSGallery' -Scope 'CurrentUser' -Force -AllowClobber -ErrorAction Stop
        Import-Module -Name 'PowerShellGet' -RequiredVersion $Version -Force -ErrorAction Stop
    }
}

function Install-WUDevPSResourceGet {
    param(
        [Parameter(Mandatory)]
        [string]$Version
    )

    $availablePSResourceGet = Get-Module -Name 'Microsoft.PowerShell.PSResourceGet' -ListAvailable |
        Where-Object { $_.Version -eq [version]$Version }

    if (-not $availablePSResourceGet) {
        Install-WUDevPowerShellGet -Version '2.2.5'
        PowerShellGet\Install-Module -Name 'Microsoft.PowerShell.PSResourceGet' -RequiredVersion $Version -Repository 'PSGallery' -Scope 'CurrentUser' -Force -AllowClobber -ErrorAction Stop
    }

    Import-Module -Name 'Microsoft.PowerShell.PSResourceGet' -RequiredVersion $Version -Force -ErrorAction Stop
    if ($null -eq (Get-PSResourceRepository -Name 'PSGallery' -ErrorAction Ignore)) {
        Register-PSResourceRepository -PSGallery -Trusted -ErrorAction Stop
    } else {
        Set-PSResourceRepository -Name 'PSGallery' -Trusted -ErrorAction Stop
    }
}

function Install-WUDevModuleDependency {
    param(
        [Parameter(Mandatory)]
        [hashtable]$Requirements
    )

    foreach ($moduleName in $Requirements.Keys) {
        if ($moduleName -eq 'Microsoft.PowerShell.PSResourceGet') {
            continue
        }

        Install-PSResource -Name $moduleName -Version $Requirements[$moduleName] -Scope 'CurrentUser' -TrustRepository -Quiet -ErrorAction Stop
    }
}

function Install-WUDevModule {
    [CmdletBinding()]
    param()

    if (-not $requirements.ContainsKey('Microsoft.PowerShell.PSResourceGet')) {
        throw 'A required development module is not pinned: Microsoft.PowerShell.PSResourceGet'
    }

    # Zero lets Windows choose the TLS version. Otherwise, allow TLS 1.2 and later only.
    $protocol = [Net.ServicePointManager]::SecurityProtocol
    if ([int]$protocol -ne 0) {
        $oldProtocols = [Net.SecurityProtocolType]'Ssl3, Tls, Tls11'
        [Net.ServicePointManager]::SecurityProtocol = ($protocol -band -bnot $oldProtocols) -bor [Net.SecurityProtocolType]::Tls12
    }

    Install-WUDevPSResourceGet -Version $requirements['Microsoft.PowerShell.PSResourceGet']
    Install-WUDevModuleDependency -Requirements $requirements
}

# The module exports Test-WUCommand and Assert-WUCommand, so these helpers take other names and do not hide them.
function Test-WUDevCommand {
    [CmdletBinding()]
    [OutputType([bool])]
    param(
        [Parameter(Mandatory = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$Name
    )

    [bool](Get-Command -Name $Name -ErrorAction Ignore)
}

function Assert-WUDevCommand {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$Name,

        [Parameter(Mandatory = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$Purpose
    )

    if (-not (Test-WUDevCommand -Name $Name)) {
        throw "$Name was not found on PATH. $Purpose"
    }
}

function Get-WUDevSourceFile {
    $rootFileNames = @(
        'install.ps1'
        'dev.ps1'
        'build.requirements.psd1'
        'PSScriptFormatterSettings.psd1'
        'PSScriptAnalyzerSettings.psd1'
        'tools/PSScriptAnalyzerRules.psm1'
    )
    $files = @()

    foreach ($rootFileName in $rootFileNames) {
        $rootFilePath = Join-Path -Path $repositoryRoot -ChildPath $rootFileName
        if (Test-Path -LiteralPath $rootFilePath -PathType Leaf) {
            $files += Get-Item -LiteralPath $rootFilePath
        }
    }

    $sourceDirectories = @(
        $moduleSourceDirectory
        (Join-Path -Path $repositoryRoot -ChildPath 'tests')
    )
    foreach ($sourceDirectory in $sourceDirectories) {
        if (-not (Test-Path -LiteralPath $sourceDirectory -PathType Container)) {
            continue
        }

        $files += Get-ChildItem -LiteralPath $sourceDirectory -File -Recurse |
            Where-Object { $_.Extension -in @('.ps1', '.psd1', '.ps1xml') }
    }

    @($files | Sort-Object -Property FullName -Unique)
}

function Get-WUDevDotnetSourceFile {
    $projectDirectories = @(
        (Split-Path -Path $nativeProjectPath -Parent)
        (Split-Path -Path $fakeHttpServerProjectPath -Parent)
        (Split-Path -Path $fakeCommandProjectPath -Parent)
    )
    $files = @()

    foreach ($projectDirectory in $projectDirectories) {
        if (-not (Test-Path -LiteralPath $projectDirectory -PathType Container)) {
            continue
        }

        $files += Get-ChildItem -LiteralPath $projectDirectory -File -Recurse |
            Where-Object {
                $_.Extension -in @('.cs', '.csproj') -and
                $_.FullName -notmatch '[\\/](bin|obj)[\\/]'
            }
    }

    @($files | Sort-Object -Property FullName -Unique)
}

function Assert-WUDevAsciiFile {
    param(
        [Parameter(Mandatory = $true)]
        [System.IO.FileInfo]$File
    )

    [byte[]]$bytes = [System.IO.File]::ReadAllBytes($File.FullName)
    if (
        $bytes.Length -ge 3 -and
        ($bytes | Select-Object -First 1) -eq 0xEF -and
        $bytes[1] -eq 0xBB -and
        $bytes[2] -eq 0xBF
    ) {
        throw "A UTF-8 BOM is not allowed: $($File.FullName)"
    }

    if ($bytes -contains 0x0D) {
        throw "A carriage return is not allowed: $($File.FullName)"
    }

    foreach ($byte in $bytes) {
        if ($byte -gt 0x7F) {
            throw "A non-ASCII byte is not allowed: $($File.FullName)"
        }
    }
}

function Assert-WUDevPowerShellSyntax {
    param(
        [Parameter(Mandatory = $true)]
        [System.IO.FileInfo]$File
    )

    $tokens = $null
    $parseErrors = $null
    [System.Management.Automation.Language.Parser]::ParseFile(
        $File.FullName,
        [ref]$tokens,
        [ref]$parseErrors
    ) | Out-Null

    if (@($parseErrors).Count -gt 0) {
        $messages = @($parseErrors | ForEach-Object { $_.Message }) -join [Environment]::NewLine
        throw "Windows PowerShell syntax errors were found in $($File.FullName):$([Environment]::NewLine)$messages"
    }
}

function Assert-WUDevFunctionFile {
    param(
        [Parameter(Mandatory = $true)]
        [System.IO.FileInfo]$File
    )

    $tokens = $null
    $parseErrors = $null
    $ast = [System.Management.Automation.Language.Parser]::ParseFile(
        $File.FullName,
        [ref]$tokens,
        [ref]$parseErrors
    )
    $functionDefinitions = @(
        $ast.FindAll(
            {
                param($node)

                $node -is [System.Management.Automation.Language.FunctionDefinitionAst]
            },
            $true
        )
    )

    if ($functionDefinitions.Count -ne 1) {
        throw "A function source file must contain exactly one function: $($File.FullName)"
    }

    if (($functionDefinitions | Select-Object -First 1).Name -cne $File.BaseName) {
        throw "The function and file names must match: $($File.FullName)"
    }
}

function Assert-WUDevSource {
    $requiredPaths = @(
        $moduleSourceDirectory
        (Join-Path -Path $moduleSourceDirectory -ChildPath 'Public')
        (Join-Path -Path $moduleSourceDirectory -ChildPath 'Private')
        $sourceManifestPath
        $buildConfigurationPath
        $formatterSettingsPath
        $analyzerSettingsPath
        $nativeProjectPath
        $fakeHttpServerProjectPath
        $fakeCommandProjectPath
    )
    foreach ($requiredPath in $requiredPaths) {
        if (-not (Test-Path -LiteralPath $requiredPath)) {
            throw "A required source path was not found: $requiredPath"
        }
    }

    $sourceModuleFiles = @(
        Get-ChildItem -LiteralPath $moduleSourceDirectory -Filter '*.psm1' -File -Recurse
    )
    if ($sourceModuleFiles.Count -gt 0) {
        throw 'Source .psm1 files are not allowed. ModuleBuilder must generate the script module.'
    }

    $sourceManifest = Import-PowerShellDataFile -Path $sourceManifestPath
    if ([string]$sourceManifest.PowerShellVersion -ne '5.1') {
        throw 'The source manifest must target Windows PowerShell 5.1.'
    }
    if ('Desktop' -notin @($sourceManifest.CompatiblePSEditions)) {
        throw 'The source manifest must target the Desktop edition.'
    }
    foreach ($emptyManifestKey in @('RequiredModules', 'FunctionsToExport', 'VariablesToExport', 'AliasesToExport')) {
        if (@($sourceManifest[$emptyManifestKey]).Count -gt 0) {
            throw "The source manifest value must be empty: $emptyManifestKey"
        }
    }

    $buildConfiguration = Import-PowerShellDataFile -Path $buildConfigurationPath
    foreach ($copyPath in @($buildConfiguration.CopyPaths)) {
        $resolvedCopyPath = Join-Path -Path $moduleSourceDirectory -ChildPath $copyPath
        if (-not (Test-Path -LiteralPath $resolvedCopyPath)) {
            throw "A ModuleBuilder CopyPaths entry does not exist: $resolvedCopyPath"
        }
    }

    $sourceFiles = @(Get-WUDevSourceFile)
    foreach ($sourceFile in $sourceFiles) {
        Assert-WUDevAsciiFile -File $sourceFile
        Assert-WUDevPowerShellSyntax -File $sourceFile
    }

    foreach ($dotnetSourceFile in @(Get-WUDevDotnetSourceFile)) {
        Assert-WUDevAsciiFile -File $dotnetSourceFile
    }

    $functionDirectories = @(
        (Join-Path -Path $moduleSourceDirectory -ChildPath 'Public')
        (Join-Path -Path $moduleSourceDirectory -ChildPath 'Private')
    )
    foreach ($functionDirectory in $functionDirectories) {
        $functionFiles = @(
            Get-ChildItem -LiteralPath $functionDirectory -Filter '*.ps1' -File
        )
        foreach ($functionFile in $functionFiles) {
            Assert-WUDevFunctionFile -File $functionFile
        }
    }
}

function Invoke-WUDevFormat {
    param(
        [switch]$Check
    )

    $differentFiles = @()
    foreach ($sourceFile in @(Get-WUDevSourceFile)) {
        $sourceText = [System.IO.File]::ReadAllText($sourceFile.FullName)
        $formattedText = Invoke-Formatter -ScriptDefinition $sourceText -Settings $formatterSettingsPath

        if ($Check) {
            if ($sourceText -cne $formattedText) {
                $differentFiles += $sourceFile.FullName
            }
            continue
        }

        [System.IO.File]::WriteAllText(
            $sourceFile.FullName,
            $formattedText,
            [System.Text.Encoding]::ASCII
        )
    }

    if ($differentFiles.Count -gt 0) {
        throw "PowerShell formatting differs in:$([Environment]::NewLine)$($differentFiles -join [Environment]::NewLine)"
    }
}

function Invoke-WUDevAnalyze {
    $settings = Import-PowerShellDataFile -Path $analyzerSettingsPath
    $settings.CustomRulePath = [string[]]@($analyzerRulesPath)
    $analysisResults = @()
    foreach ($sourceFile in @(Get-WUDevSourceFile)) {
        $analysisResults += @(
            Invoke-ScriptAnalyzer -Path $sourceFile.FullName -Settings $settings
        )
    }

    if ($analysisResults.Count -gt 0) {
        $formattedResults = @(
            $analysisResults | ForEach-Object {
                '{0}:{1}:{2}: {3} {4}: {5}' -f
                $_.ScriptPath, $_.Line, $_.Column, $_.Severity, $_.RuleName, $_.Message
            }
        ) -join [Environment]::NewLine
        throw "PSScriptAnalyzer reported findings:$([Environment]::NewLine)$formattedResults"
    }
}

function Publish-WUDevDotnetAssembly {
    param(
        [Parameter(Mandatory = $true)]
        [string]$ProjectPath,

        [Parameter(Mandatory = $true)]
        [string]$TargetFramework,

        [Parameter(Mandatory = $true)]
        [string]$AssemblyFileName,

        # Copies the assembly here as well. Test assemblies are loaded from the build output, so they omit it.
        [string]$DestinationDirectory
    )

    Assert-WUDevCommand -Name 'dotnet' -Purpose 'Install the .NET SDK 8.0 or later. The dotnet command compiles the PSWinUtil assemblies.'

    $projectName = [System.IO.Path]::GetFileNameWithoutExtension($ProjectPath)
    $intermediateDirectory = Join-Path -Path $artifactsBinDirectory -ChildPath "$projectName/$TargetFramework"
    $previousErrorActionPreference = $ErrorActionPreference
    $ErrorActionPreference = 'Continue'
    try {
        $buildOutput = & 'dotnet' build $ProjectPath --configuration 'Release' --framework $TargetFramework --output $intermediateDirectory --nologo 2>&1
    } finally {
        $ErrorActionPreference = $previousErrorActionPreference
    }

    if ($LASTEXITCODE -ne 0) {
        $buildMessage = @($buildOutput) -join [Environment]::NewLine
        throw "The dotnet build failed for $ProjectPath ($TargetFramework):$([Environment]::NewLine)$buildMessage"
    }

    $builtAssemblyPath = Join-Path -Path $intermediateDirectory -ChildPath $AssemblyFileName
    if (-not (Test-Path -LiteralPath $builtAssemblyPath -PathType Leaf)) {
        throw "The dotnet build did not generate an expected assembly: $builtAssemblyPath"
    }

    if (-not $DestinationDirectory) {
        return
    }

    if (-not (Test-Path -LiteralPath $DestinationDirectory -PathType Container)) {
        New-Item -Path $DestinationDirectory -ItemType 'Directory' -Force | Out-Null
    }

    Copy-Item -LiteralPath $builtAssemblyPath -Destination $DestinationDirectory -Force
}

function Get-WUDevRelativePath {
    [CmdletBinding()]
    [OutputType([string])]
    param(
        [Parameter(Mandatory = $true)]
        [string]$Path
    )

    $rootWithSeparator = $repositoryRoot.TrimEnd('\', '/') + [System.IO.Path]::DirectorySeparatorChar
    if ($Path.StartsWith($rootWithSeparator, [System.StringComparison]::OrdinalIgnoreCase)) {
        return $Path.Substring($rootWithSeparator.Length).Replace('\', '/')
    }

    $Path
}

function Import-WUDevPlatyPS {
    if (-not (Get-Module -Name 'Microsoft.PowerShell.PlatyPS')) {
        Import-RequiredModule -Name 'Microsoft.PowerShell.PlatyPS'
    }
}

function Get-WUDevCommandHelpFile {
    [CmdletBinding()]
    [OutputType([System.IO.FileInfo])]
    param(
        [Parameter(Mandatory = $true)]
        [string]$Directory,

        [Parameter(Mandatory = $true)]
        [string]$Culture
    )

    if (-not $commandHelpCultures.Contains($Culture)) {
        throw "Command help is not written for the culture: $Culture"
    }

    $suffix = [string]$commandHelpCultures[$Culture]
    # A longer suffix of another culture, such as .ja.md for .md, marks a file of that culture.
    $longerSuffixes = @(
        $commandHelpCultures.Values |
            Where-Object { $_ -ne $suffix -and $_.EndsWith($suffix, [System.StringComparison]::OrdinalIgnoreCase) }
    )
    [System.IO.FileInfo[]]$files = @(
        Get-ChildItem -LiteralPath $Directory -File -Filter '*.md' |
            Where-Object {
                $fileName = $_.Name
                $fileName.EndsWith($suffix, [System.StringComparison]::OrdinalIgnoreCase) -and
                -not ($longerSuffixes | Where-Object { $fileName.EndsWith($_, [System.StringComparison]::OrdinalIgnoreCase) })
            }
    )
    [string[]]$fileNames = @($files | ForEach-Object { $_.Name })
    [System.Array]::Sort($fileNames, $files, [System.StringComparer]::Ordinal)
    $files
}

function Get-WUDevCommandHelpText {
    [CmdletBinding()]
    [OutputType([System.Management.Automation.PSCustomObject])]
    param(
        [Parameter(Mandatory = $true)]
        [string]$Culture
    )

    $helpText = [System.IO.File]::ReadAllText($commandHelpTextPath, [System.Text.Encoding]::UTF8) | ConvertFrom-Json
    $cultureText = $helpText.PSObject.Properties[$Culture]
    if ($null -eq $cultureText) {
        throw "The fixed command help text is not defined for the culture: $Culture"
    }

    $cultureText.Value
}

function ConvertTo-WUDevCommandHelpMarkdown {
    [CmdletBinding()]
    [OutputType([string])]
    param(
        [Parameter(Mandatory = $true)]
        [AllowEmptyString()]
        [string]$Text,

        [Parameter(Mandatory = $true)]
        [string]$Culture
    )

    $helpText = Get-WUDevCommandHelpText -Culture $Culture
    $markdown = $Text.TrimStart([char]0xFEFF).Replace("`r`n", "`n")
    # PlatyPS 1.0.4 writes these placeholders even when a command has no aliases or related links.
    $markdown = $markdown.Replace("## ALIASES`n`nThis cmdlet has the following aliases,`n  {{Insert list of aliases}}`n", '')
    $markdown = $markdown.Replace("{{ Fill in the related links here }}`n", '')
    # PlatyPS writes the common parameter paragraph in English for every locale.
    $commonParameters = [string]$helpText.CommonParameters
    $markdown = [regex]::Replace(
        $markdown,
        '(?s)(?<Head>### CommonParameters\n\n).*?(?<Tail>\n\n## INPUTS)',
        { param($match) $match.Groups['Head'].Value + $commonParameters + $match.Groups['Tail'].Value }
    )
    $markdown = [regex]::Replace($markdown, '\n{3,}', "`n`n")
    $markdown.TrimEnd("`n") + "`n"
}

function Get-WUDevCommandHelpMarkdown {
    [CmdletBinding()]
    [OutputType([string])]
    param(
        [Parameter(Mandatory = $true)]
        [System.Management.Automation.CommandInfo]$Command,

        [Parameter(Mandatory = $true)]
        [string]$Path,

        [Parameter(Mandatory = $true)]
        [string]$Culture
    )

    $helpText = Get-WUDevCommandHelpText -Culture $Culture
    $placeholder = '{{ Fill in the Description }}'
    # The syntax and parameter metadata always come from the command. Only the text comes from the file.
    # New-CommandHelp reads help objects with properties that strict mode rejects.
    $newCommandHelp = {
        Set-StrictMode -Off
        New-CommandHelp -CommandInfo $Command
    }
    $commandHelp = & $newCommandHelp
    $descriptions = @{}
    if (Test-Path -LiteralPath $Path -PathType Leaf) {
        $help = Import-MarkdownCommandHelp -Path $Path -ErrorAction Stop
        foreach ($parameter in $help.Parameters) {
            $descriptions[$parameter.Name] = $parameter.Description
        }
    } else {
        $help = & $newCommandHelp
        $help.Synopsis = '{{ Fill in the Synopsis }}'
        $help.Description = $placeholder
        $help.Notes = ''
        $help.Examples.Clear()
        $exampleText = "``````powershell`n{{ Add example code here }}`n```````n`n{{ Add example description here }}`n"
        $help.Examples.Add([Microsoft.PowerShell.PlatyPS.Model.Example]::new(($helpText.ExampleTitle -f 1), $exampleText))
        foreach ($typeHelp in @($help.Inputs) + @($help.Outputs)) {
            $typeHelp.Description = ''
        }
        $help.RelatedLinks.Clear()
    }

    $help.Locale = [cultureinfo]$Culture
    $help.Metadata['Locale'] = $Culture
    $help.Metadata['HelpUri'] = $commandHelp.Metadata['HelpUri']
    $help.Metadata['external help file'] = "$($Command.Module.Name)-help.xml"
    $help.OnlineVersionUrl = $commandHelp.OnlineVersionUrl
    $help.Syntax.Clear()
    foreach ($syntax in $commandHelp.Syntax) {
        $help.Syntax.Add($syntax)
    }

    $help.Parameters.Clear()
    foreach ($parameter in $commandHelp.Parameters) {
        if ($parameter.Name -in @('WhatIf', 'Confirm')) {
            $parameter.Description = [string]$helpText.($parameter.Name)
        } elseif ($descriptions.ContainsKey($parameter.Name)) {
            $parameter.Description = $descriptions[$parameter.Name]
        } else {
            $parameter.Description = $placeholder
        }
        $help.Parameters.Add($parameter)
    }

    $temporaryDirectory = Join-Path -Path ([System.IO.Path]::GetTempPath()) -ChildPath ([guid]::NewGuid().ToString('N'))
    try {
        $file = Export-MarkdownCommandHelp -CommandHelp $help -OutputFolder $temporaryDirectory -Force -ErrorAction Stop
        $markdown = [System.IO.File]::ReadAllText($file.FullName, [System.Text.Encoding]::UTF8)
    } finally {
        if (Test-Path -LiteralPath $temporaryDirectory) {
            Remove-Item -LiteralPath $temporaryDirectory -Recurse -Force
        }
    }

    ConvertTo-WUDevCommandHelpMarkdown -Text $markdown -Culture $Culture
}

function Update-WUDevCommandHelp {
    [CmdletBinding(SupportsShouldProcess = $true)]
    param(
        [Parameter(Mandatory = $true)]
        [string]$ManifestPath,

        [Parameter(Mandatory = $true)]
        [string]$Directory,

        [Parameter()]
        [switch]$Check
    )

    Import-WUDevPlatyPS
    $moduleName = [System.IO.Path]::GetFileNameWithoutExtension($ManifestPath)
    $commandNames = [string[]]@((Import-PowerShellDataFile -LiteralPath $ManifestPath).FunctionsToExport)
    Get-Module -Name $moduleName -All | Remove-Module -Force
    $null = Import-Module -Name $ManifestPath -Force -ErrorAction Stop

    $utf8NoBom = [System.Text.UTF8Encoding]::new($false)
    $expectedPaths = [System.Collections.Generic.HashSet[string]]::new([System.StringComparer]::OrdinalIgnoreCase)
    $outdatedPaths = [System.Collections.Generic.List[string]]::new()
    foreach ($commandName in $commandNames) {
        # The command overrides exist only in Windows PowerShell, outside the exported function table.
        $command = Get-Command -Name $commandName -CommandType Function -ErrorAction Ignore |
            Where-Object { $null -ne $_.Module -and $_.Module.Name -eq $moduleName } |
            Select-Object -First 1
        if ($null -eq $command) {
            throw "The exported command is unavailable in this session: $commandName. Run this command in Windows PowerShell 5.1."
        }

        foreach ($culture in $commandHelpCultures.Keys) {
            $path = Join-Path -Path $Directory -ChildPath ($commandName + $commandHelpCultures[$culture])
            $null = $expectedPaths.Add($path)
            $markdown = Get-WUDevCommandHelpMarkdown -Command $command -Path $path -Culture $culture
            $currentMarkdown = $null
            if (Test-Path -LiteralPath $path -PathType Leaf) {
                $currentMarkdown = [System.IO.File]::ReadAllText($path, [System.Text.Encoding]::UTF8).Replace("`r`n", "`n")
            }
            if ($currentMarkdown -ceq $markdown) {
                continue
            }

            if ($Check) {
                $outdatedPaths.Add($path)
            } elseif ($PSCmdlet.ShouldProcess($path, 'Write the command help')) {
                [System.IO.File]::WriteAllText($path, $markdown, $utf8NoBom)
            }
        }
    }

    foreach ($file in @(Get-ChildItem -LiteralPath $Directory -File -Filter '*.md')) {
        if ($expectedPaths.Contains($file.FullName)) {
            continue
        }

        if ($Check) {
            $outdatedPaths.Add($file.FullName)
        } elseif ($PSCmdlet.ShouldProcess($file.FullName, 'Remove the help of a command that is not exported')) {
            Remove-Item -LiteralPath $file.FullName -Force
        }
    }

    if ($outdatedPaths.Count -gt 0) {
        $relativePaths = @($outdatedPaths | ForEach-Object { Get-WUDevRelativePath -Path $_ })
        throw "The command help is out of date. Run '.\dev.ps1 docs' and review the changes: $($relativePaths -join ', ')"
    }
}

function Repair-WUDevMaml {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$Path
    )

    # PlatyPS 1.0.4 writes the whole example, fenced code included, to maml:introduction and separates
    # paragraphs with U+0080. Get-Help shows dev:code as the example command and dev:remarks as its text.
    # PlatyPS also writes an Online Version link without a URI. Get-Help would list it under related links
    # and suggest the -Online parameter, which fails without a URI.
    $commandNamespace = 'http://schemas.microsoft.com/maml/dev/command/2004/10'
    $mamlNamespace = 'http://schemas.microsoft.com/maml/2004/10'
    $devNamespace = 'http://schemas.microsoft.com/maml/dev/2004/10'
    $document = [System.Xml.XmlDocument]::new()
    $document.Load($Path)
    $namespaces = [System.Xml.XmlNamespaceManager]::new($document.NameTable)
    $namespaces.AddNamespace('command', $commandNamespace)
    $namespaces.AddNamespace('maml', $mamlNamespace)
    $namespaces.AddNamespace('dev', $devNamespace)
    $separator = [string][char]0x80
    foreach ($example in @($document.SelectNodes('//command:example', $namespaces))) {
        $title = $example.SelectSingleNode('maml:title', $namespaces).InnerText
        $introduction = $example.SelectSingleNode('maml:introduction', $namespaces)
        $codeBlocks = @()
        $remarkParagraphs = @()
        foreach ($paragraph in @($introduction.SelectNodes('maml:para', $namespaces))) {
            $text = $paragraph.InnerText
            $codeMatch = [regex]::Match($text, '\A```[^\n]*\n(?<Code>[\s\S]*?)\n```\z')
            if ($codeMatch.Success) {
                $codeBlocks += $codeMatch.Groups['Code'].Value
            } elseif (-not [string]::IsNullOrWhiteSpace($text.Replace($separator, ''))) {
                $remarkParagraphs += $text
            }
        }
        if ($codeBlocks.Count -ne 1) {
            throw "An example must contain exactly one code block: $title in $Path"
        }

        $introduction.RemoveAll()
        $example.SelectSingleNode('dev:code', $namespaces).InnerText = $codeBlocks[0]
        $remarks = $example.SelectSingleNode('dev:remarks', $namespaces)
        $remarks.RemoveAll()
        foreach ($remarkParagraph in $remarkParagraphs) {
            $paragraphElement = $document.CreateElement('maml', 'para', $mamlNamespace)
            $paragraphElement.InnerText = $remarkParagraph
            $null = $remarks.AppendChild($paragraphElement)
        }
    }

    foreach ($link in @($document.SelectNodes('//command:relatedLinks/maml:navigationLink', $namespaces))) {
        $uri = $link.SelectSingleNode('maml:uri', $namespaces)
        if ($null -eq $uri -or [string]::IsNullOrWhiteSpace($uri.InnerText)) {
            $null = $link.ParentNode.RemoveChild($link)
        }
    }
    foreach ($relatedLinks in @($document.SelectNodes('//command:relatedLinks', $namespaces))) {
        if ($null -eq $relatedLinks.SelectSingleNode('*')) {
            $null = $relatedLinks.ParentNode.RemoveChild($relatedLinks)
        }
    }

    $writerSettings = [System.Xml.XmlWriterSettings]::new()
    $writerSettings.Indent = $true
    $writerSettings.Encoding = [System.Text.UTF8Encoding]::new($false)
    $writer = [System.Xml.XmlWriter]::Create($Path, $writerSettings)
    try {
        $document.Save($writer)
    } finally {
        $writer.Dispose()
    }
}

function Export-WUDevCommandHelp {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$SourceDirectory,

        [Parameter(Mandatory = $true)]
        [string]$ModuleDirectory
    )

    Import-WUDevPlatyPS
    $moduleName = Split-Path -Path $ModuleDirectory -Leaf
    foreach ($culture in $commandHelpCultures.Keys) {
        $files = @(Get-WUDevCommandHelpFile -Directory $SourceDirectory -Culture $culture)
        if ($files.Count -eq 0) {
            throw "No $culture command help was found: $SourceDirectory"
        }

        $commandHelp = @(Import-MarkdownCommandHelp -Path $files.FullName -ErrorAction Stop)
        # PlatyPS 1.0.4 keeps the Locale of the front matter only in Metadata.
        foreach ($help in $commandHelp) {
            $locale = [string]$help.Metadata['Locale']
            if ($locale -ne $culture) {
                throw "The command help of $($help.Title) declares the locale '$locale' instead of $culture."
            }
        }

        # PlatyPS writes <ModuleName>/<ModuleName>-Help.xml. PowerShell reads <ModuleName>-help.xml from the
        # folder of the current UI culture and falls back to en-US.
        $temporaryDirectory = Join-Path -Path ([System.IO.Path]::GetTempPath()) -ChildPath ([guid]::NewGuid().ToString('N'))
        try {
            $mamlFiles = @(Export-MamlCommandHelp -CommandHelp $commandHelp -OutputFolder $temporaryDirectory -Force -ErrorAction Stop)
            if ($mamlFiles.Count -ne 1) {
                throw "PlatyPS generated $($mamlFiles.Count) help files for $culture instead of one."
            }

            $cultureDirectory = Join-Path -Path $ModuleDirectory -ChildPath $culture
            $null = New-Item -Path $cultureDirectory -ItemType Directory -Force
            $destinationPath = Join-Path -Path $cultureDirectory -ChildPath "$moduleName-help.xml"
            Move-Item -LiteralPath $mamlFiles[0].FullName -Destination $destinationPath -Force
            Repair-WUDevMaml -Path $destinationPath
        } finally {
            if (Test-Path -LiteralPath $temporaryDirectory) {
                Remove-Item -LiteralPath $temporaryDirectory -Recurse -Force
            }
        }
    }
}

function Invoke-WUDevBuild {
    $staleDirectories = @(
        $outputModuleDirectory
        foreach ($projectPath in @($nativeProjectPath, $fakeHttpServerProjectPath, $fakeCommandProjectPath)) {
            Join-Path -Path $artifactsBinDirectory -ChildPath ([System.IO.Path]::GetFileNameWithoutExtension($projectPath))
        }
    )
    foreach ($staleDirectory in $staleDirectories) {
        if (Test-Path -LiteralPath $staleDirectory) {
            Remove-Item -LiteralPath $staleDirectory -Recurse -Force
        }
    }

    $sourceManifest = Import-PowerShellDataFile -LiteralPath $sourceManifestPath
    $sourceReleaseVersion = Get-ReleaseManifestVersion -Manifest $sourceManifest
    Build-Module -SourcePath $buildConfigurationPath -SemVer $sourceReleaseVersion | Out-Null

    foreach ($expectedPath in @($outputManifestPath, $outputModulePath)) {
        if (-not (Test-Path -LiteralPath $expectedPath -PathType Leaf)) {
            throw "ModuleBuilder did not generate an expected file: $expectedPath"
        }
    }

    Export-WUDevCommandHelp -SourceDirectory $commandHelpDirectory -ModuleDirectory $outputModuleDirectory

    $nativeAssemblyParameters = @{
        ProjectPath = $nativeProjectPath
        TargetFramework = 'netstandard2.0'
        AssemblyFileName = 'PSWinUtil.Native.dll'
        DestinationDirectory = $outputLibraryDirectory
    }
    Publish-WUDevDotnetAssembly @nativeAssemblyParameters

    # The tests run only in Windows PowerShell 5.1, which loads .NET Framework assemblies.
    $fakeHttpServerAssemblyParameters = @{
        ProjectPath = $fakeHttpServerProjectPath
        TargetFramework = 'net472'
        AssemblyFileName = 'PSWinUtil.FakeHttpServer.dll'
    }
    Publish-WUDevDotnetAssembly @fakeHttpServerAssemblyParameters

    # Tests copy this executable as adb.exe or docker.exe.
    $fakeCommandAssemblyParameters = @{
        ProjectPath = $fakeCommandProjectPath
        TargetFramework = 'net472'
        AssemblyFileName = 'PSWinUtil.FakeCommand.exe'
    }
    Publish-WUDevDotnetAssembly @fakeCommandAssemblyParameters

    $generatedPowerShellFiles = @(
        Get-ChildItem -LiteralPath $outputModuleDirectory -File -Recurse |
            Where-Object { $_.Extension -in @('.ps1', '.psd1', '.psm1', '.ps1xml') }
    )
    $utf8NoBom = [System.Text.UTF8Encoding]::new($false)
    foreach ($generatedPowerShellFile in $generatedPowerShellFiles) {
        $generatedPowerShellText = [System.IO.File]::ReadAllText($generatedPowerShellFile.FullName)
        $generatedPowerShellText = $generatedPowerShellText.Replace("`r`n", "`n").Replace("`r", "`n")
        [System.IO.File]::WriteAllText(
            $generatedPowerShellFile.FullName,
            $generatedPowerShellText,
            $utf8NoBom
        )
    }
}

function Invoke-WUDevImport {
    if (-not (Test-Path -LiteralPath $outputManifestPath -PathType Leaf)) {
        throw "Build the module before importing it: $outputManifestPath"
    }

    Import-Module -Name $outputManifestPath -Force -Global -ErrorAction Stop
}

function Assert-WUDevOutput {
    $outputFiles = @(
        Get-ChildItem -LiteralPath $outputModuleDirectory -File -Recurse |
            Where-Object { $_.Extension -in @('.ps1', '.psd1', '.psm1', '.ps1xml') }
    )
    foreach ($outputFile in $outputFiles) {
        Assert-WUDevAsciiFile -File $outputFile
        Assert-WUDevPowerShellSyntax -File $outputFile
    }

    Test-ModuleManifest -Path $outputManifestPath -ErrorAction Stop | Out-Null
    $manifest = Import-PowerShellDataFile -Path $outputManifestPath
    $referenceKeys = @(
        'RootModule'
        'ScriptsToProcess'
        'TypesToProcess'
        'FormatsToProcess'
        'RequiredAssemblies'
    )
    foreach ($referenceKey in $referenceKeys) {
        if (-not $manifest.ContainsKey($referenceKey)) {
            continue
        }

        foreach ($referencePath in @($manifest[$referenceKey])) {
            if ([string]::IsNullOrWhiteSpace([string]$referencePath)) {
                continue
            }

            $resolvedReferencePath = Join-Path -Path $outputModuleDirectory -ChildPath $referencePath
            if (-not (Test-Path -LiteralPath $resolvedReferencePath -PathType Leaf)) {
                throw "The built manifest references a missing file: $resolvedReferencePath"
            }
        }
    }

    $escapedManifestPath = $outputManifestPath.Replace("'", "''")
    $importCommand = "Import-Module -Name '$escapedManifestPath' -Force -ErrorAction Stop"
    $cleanProcessOutput = & 'powershell.exe' -NoProfile -NonInteractive -Command $importCommand 2>&1
    $exitCode = $LASTEXITCODE
    if ($exitCode -ne 0) {
        throw "A clean Windows PowerShell process could not import the module. Exit code: $exitCode$([Environment]::NewLine)$($cleanProcessOutput -join [Environment]::NewLine)"
    }
}

function Invoke-WUDevTest {
    param(
        [Parameter(Mandatory = $true)]
        [ValidateSet('unit', 'integration', 'tidy', 'tools', 'all')]
        [string]$SelectedTestType,

        [switch]$SkipBuild,

        [switch]$Coverage
    )

    if (-not $SkipBuild) {
        Invoke-WUDevBuild
    }

    $testTypes = @($SelectedTestType)
    if ($SelectedTestType -eq 'all') {
        $testTypes = @('unit', 'integration', 'tidy', 'tools')
    }

    $testPaths = @(
        foreach ($targetTestType in $testTypes) {
            Join-Path -Path $repositoryRoot -ChildPath "tests/$targetTestType"
        }
    )
    $configuration = New-PesterConfiguration
    $configuration.Run.Path = $testPaths
    $configuration.Run.PassThru = $true
    $configuration.Output.Verbosity = 'Detailed'
    $configuration.Filter.ExcludeTag = @('Online', 'Network')
    if ($Coverage) {
        # Coverage is measured on the built module that the tests import, not on the source files.
        $configuration.CodeCoverage.Enabled = $true
        $configuration.CodeCoverage.Path = @($outputModulePath)
        $configuration.CodeCoverage.OutputFormat = 'JaCoCo'
        $configuration.CodeCoverage.OutputPath = Join-Path -Path $repositoryRoot -ChildPath 'TestResults/coverage.xml'
    }

    $testResult = Invoke-Pester -Configuration $configuration
    if ($Coverage -and $null -ne $testResult -and $null -ne $testResult.CodeCoverage) {
        Write-Output ('Code coverage: {0:N1}% of commands. Report: {1}' -f $testResult.CodeCoverage.CoveragePercent, $configuration.CodeCoverage.OutputPath.Value)
    }
    if (
        $null -eq $testResult -or
        $testResult.FailedCount -gt 0 -or
        $testResult.FailedContainersCount -gt 0
    ) {
        throw 'Pester reported one or more failed tests.'
    }
}

function Invoke-WUDevNetworkIntegrationTest {
    Invoke-WUDevBuild

    $networkIntegrationTests = @(
        Get-ChildItem -LiteralPath (Join-Path -Path $repositoryRoot -ChildPath 'tests') -File -Recurse -Filter '*.NetworkIntegration.Tests.ps1'
    )
    if ($networkIntegrationTests.Count -eq 0) {
        throw 'No network integration tests were found.'
    }

    $configuration = New-PesterConfiguration
    $configuration.Run.Path = @($networkIntegrationTests.FullName)
    $configuration.Run.PassThru = $true
    $configuration.Output.Verbosity = 'Detailed'
    $configuration.Filter.Tag = @('Network')

    $testResult = Invoke-Pester -Configuration $configuration
    if (
        $null -eq $testResult -or
        $testResult.FailedCount -gt 0 -or
        $testResult.FailedContainersCount -gt 0
    ) {
        throw 'Pester reported one or more failed network integration tests.'
    }
}
function Get-CommandReference {
    [CmdletBinding()]
    [OutputType([string])]
    param(
        # The reference document. Only the rows of its command table are generated.
        [Parameter(Mandatory = $true)]
        [string]$Path,

        [Parameter(Mandatory = $true)]
        [string]$HelpDirectory,

        [Parameter(Mandatory = $true)]
        [string]$Culture,

        [Parameter(Mandatory = $true)]
        [string[]]$CommandName
    )

    if (-not $commandHelpCultures.Contains($Culture)) {
        throw "Command help is not written for the culture: $Culture"
    }

    $suffix = [string]$commandHelpCultures[$Culture]
    $lines = @([System.IO.File]::ReadAllText($Path, [System.Text.Encoding]::UTF8).Replace("`r`n", "`n") -split "`n")
    $separatorIndexes = @(
        for ($index = 0; $index -lt $lines.Count; $index++) {
            if ($lines[$index] -ceq '| --- | --- |') {
                $index
            }
        }
    )
    if ($separatorIndexes.Count -ne 1) {
        throw "The command reference must contain exactly one two-column table: $Path"
    }

    $firstRowIndex = $separatorIndexes[0] + 1
    $nextIndex = $firstRowIndex
    while ($nextIndex -lt $lines.Count -and $lines[$nextIndex].StartsWith('|')) {
        $nextIndex++
    }

    $sortedNames = [string[]]@($CommandName)
    [System.Array]::Sort($sortedNames, [System.StringComparer]::Ordinal)
    $linkDirectory = Split-Path -Path $HelpDirectory -Leaf
    $rows = @(
        foreach ($name in $sortedNames) {
            $helpPath = Join-Path -Path $HelpDirectory -ChildPath ($name + $suffix)
            if (-not (Test-Path -LiteralPath $helpPath -PathType Leaf)) {
                throw "The $Culture help of $name was not found: $helpPath"
            }

            $markdown = [System.IO.File]::ReadAllText($helpPath, [System.Text.Encoding]::UTF8).Replace("`r`n", "`n")
            $synopsisMatch = [regex]::Match($markdown, '(?s)\n## SYNOPSIS\n\n(?<Synopsis>.*?)\n\n## ')
            if (-not $synopsisMatch.Success -or [string]::IsNullOrWhiteSpace($synopsisMatch.Groups['Synopsis'].Value)) {
                throw "The $Culture help of $name has no synopsis: $helpPath"
            }

            $cell = [System.Net.WebUtility]::HtmlEncode($synopsisMatch.Groups['Synopsis'].Value.Trim())
            $cell = $cell.Replace('\', '\\').Replace('`', '\`').Replace('|', '&#124;')
            $cell = $cell -replace '\n', '<br>'
            '| [`{0}`]({1}/{0}{2}) | {3} |' -f $name, $linkDirectory, $suffix, $cell
        }
    )

    $before = @($lines[0..($firstRowIndex - 1)])
    $after = @()
    if ($nextIndex -lt $lines.Count) {
        $after = @($lines[$nextIndex..($lines.Count - 1)])
    }
    (@($before) + $rows + $after) -join "`n"
}

function Update-CommandReference {
    [CmdletBinding(SupportsShouldProcess = $true)]
    param(
        [Parameter(Mandatory = $true)]
        [string]$Path,

        [Parameter(Mandatory = $true)]
        [string]$HelpDirectory,

        [Parameter(Mandatory = $true)]
        [string]$Culture,

        [Parameter(Mandatory = $true)]
        [string[]]$CommandName,

        [Parameter()]
        [switch]$Check
    )

    $reference = Get-CommandReference -Path $Path -HelpDirectory $HelpDirectory -Culture $Culture -CommandName $CommandName
    $expectedBytes = [System.Text.UTF8Encoding]::new($false).GetBytes($reference)
    $relativePath = Get-WUDevRelativePath -Path $Path
    if ($Check) {
        $actualBytes = [System.IO.File]::ReadAllBytes($Path)
        if (-not [System.Linq.Enumerable]::SequenceEqual($expectedBytes, $actualBytes)) {
            throw "$relativePath is out of date. Run '.\dev.ps1 docs' and commit the generated file."
        }
        return
    }

    if ($PSCmdlet.ShouldProcess($Path, 'Write the generated command table')) {
        [System.IO.File]::WriteAllBytes($Path, $expectedBytes)
    }
}

function ConvertTo-WUDevMarkdownCell {
    [CmdletBinding()]
    [OutputType([string])]
    param(
        [Parameter(Mandatory = $true)]
        [AllowEmptyString()]
        [string]$Text
    )

    $cell = [System.Net.WebUtility]::HtmlEncode($Text)
    $cell = $cell.Replace('\', '\\').Replace('`', '\`').Replace('|', '&#124;')
    $cell -replace '\r?\n', '<br>'
}

function Get-WUDevTestBlockName {
    [CmdletBinding()]
    [OutputType([string])]
    param(
        [Parameter(Mandatory = $true)]
        [System.Management.Automation.Language.CommandAst]$CommandAst
    )

    $nameAst = $CommandAst.CommandElements[1]
    if ($nameAst -is [System.Management.Automation.Language.StringConstantExpressionAst]) {
        return $nameAst.Value
    }
    if ($nameAst -is [System.Management.Automation.Language.ExpandableStringExpressionAst]) {
        return $nameAst.Value
    }

    throw "The test block name must be a string: $($CommandAst.Extent.File):$($CommandAst.Extent.StartLineNumber)"
}

function Get-WUDevTestInput {
    [CmdletBinding()]
    [OutputType([System.Management.Automation.PSCustomObject])]
    param(
        [Parameter(Mandatory = $true)]
        [System.Management.Automation.Language.CommandAst]$CommandAst
    )

    $elements = $CommandAst.CommandElements
    for ($index = 1; $index -lt $elements.Count; $index++) {
        $element = $elements[$index]
        if ($element -isnot [System.Management.Automation.Language.CommandParameterAst] -or $element.ParameterName -notin @('ForEach', 'TestCases')) {
            continue
        }

        $valueAst = $element.Argument
        if ($null -eq $valueAst) {
            $valueAst = $elements[$index + 1]
        }
        try {
            $value = $valueAst.SafeGetValue()
        } catch {
            # Values that are computed, such as variables and casts, are known only when the tests run.
            return [pscustomobject]@{ Kind = 'Dynamic'; Items = @() }
        }

        return [pscustomobject]@{ Kind = 'Literal'; Items = @($value) }
    }

    $null
}

function Format-WUDevTestValue {
    [CmdletBinding()]
    [OutputType([string])]
    param(
        [Parameter()]
        [AllowNull()]
        [object]$Value
    )

    if ($null -eq $Value) {
        return '$null'
    }
    if ($Value -is [string]) {
        if ($Value.Length -eq 0) {
            return "''"
        }
        return $Value
    }
    if ($Value -is [bool]) {
        return '$' + ([string]$Value).ToLowerInvariant()
    }
    if ($Value -is [System.ValueType]) {
        return [string]::Format([cultureinfo]::InvariantCulture, '{0}', $Value)
    }
    if ($Value -is [System.Collections.IEnumerable] -and $Value -isnot [System.Collections.IDictionary]) {
        $items = @(foreach ($item in $Value) { Format-WUDevTestValue -Value $item })
        return '@(' + ($items -join ', ') + ')'
    }

    $Value.GetType().Name
}

function Format-WUDevTestInput {
    [CmdletBinding()]
    [OutputType([string])]
    param(
        [Parameter()]
        [AllowNull()]
        [object]$TestInput,

        [Parameter(Mandatory = $true)]
        [object]$Text
    )

    # Inputs are listed for up to this many data sets. Larger sets show only their count.
    $maximumListedInputs = 10
    if ($null -eq $TestInput) {
        return ''
    }
    if ($TestInput.Kind -eq 'Dynamic') {
        return [string]$Text.DynamicInputs
    }

    $items = @($TestInput.Items)
    if ($items.Count -gt $maximumListedInputs) {
        return [string]::Format([string]$Text.InputCount, $items.Count)
    }

    $lines = @(
        foreach ($item in $items) {
            if ($item -is [System.Collections.IDictionary]) {
                $keys = [string[]]@($item.Keys)
                [System.Array]::Sort($keys, [System.StringComparer]::Ordinal)
                (@(foreach ($key in $keys) { '{0}={1}' -f $key, (Format-WUDevTestValue -Value $item[$key]) })) -join ', '
            } else {
                Format-WUDevTestValue -Value $item
            }
        }
    )
    $lines -join "`n"
}

function Get-WUDevTestTarget {
    [CmdletBinding()]
    [OutputType([string[]])]
    param(
        [Parameter(Mandatory = $true)]
        [System.Management.Automation.Language.CommandAst]$CommandAst
    )

    $target = [System.Collections.Generic.List[string]]::new()
    for ($parent = $CommandAst.Parent; $null -ne $parent; $parent = $parent.Parent) {
        if ($parent -is [System.Management.Automation.Language.CommandAst] -and $parent.GetCommandName() -in @('Describe', 'Context')) {
            $target.Insert(0, (Get-WUDevTestBlockName -CommandAst $parent))
        }
    }
    , [string[]]$target.ToArray()
}

function Get-WUDevTestCaseId {
    [CmdletBinding()]
    [OutputType([string])]
    param(
        [Parameter(Mandatory = $true)]
        [string]$Key
    )

    $sha256 = [System.Security.Cryptography.SHA256]::Create()
    try {
        $hash = $sha256.ComputeHash([System.Text.UTF8Encoding]::new($false).GetBytes($Key))
    } finally {
        $sha256.Dispose()
    }
    'TC-' + [System.BitConverter]::ToString($hash, 0, 4).Replace('-', '').ToLowerInvariant()
}

function Get-WUDevTestFileCase {
    [CmdletBinding()]
    [OutputType([System.Management.Automation.PSCustomObject])]
    param(
        [Parameter(Mandatory = $true)]
        [string]$Path,

        [Parameter(Mandatory = $true)]
        [string]$Suite
    )

    $tokens = $null
    $errors = $null
    $ast = [System.Management.Automation.Language.Parser]::ParseFile($Path, [ref]$tokens, [ref]$errors)
    if ($errors.Count -gt 0) {
        throw "The test file has syntax errors: $Path"
    }

    $relativePath = Get-WUDevRelativePath -Path $Path
    $blocks = $ast.FindAll({
            param($node)
            $node -is [System.Management.Automation.Language.CommandAst] -and $node.GetCommandName() -eq 'It'
        }, $true)
    $seen = @{}
    foreach ($block in $blocks) {
        $name = Get-WUDevTestBlockName -CommandAst $block
        $target = Get-WUDevTestTarget -CommandAst $block
        # The ID hashes the file, the enclosing blocks, and the name, so inserting a test keeps the other IDs.
        $key = (@($relativePath) + @($target) + @($name)) -join "`n"
        $seen[$key] = 1 + [int]$seen[$key]
        if ($seen[$key] -gt 1) {
            $key = "$key`n$($seen[$key])"
        }

        [pscustomobject]@{
            Id = Get-WUDevTestCaseId -Key $key
            Suite = $Suite
            RelativePath = $relativePath
            Target = $target
            Name = $name
            TestInput = Get-WUDevTestInput -CommandAst $block
        }
    }
}

function Get-WUDevTestCase {
    [CmdletBinding()]
    [OutputType([System.Management.Automation.PSCustomObject])]
    param()

    $testCases = @(
        foreach ($suite in $testCaseSuites) {
            $suiteDirectory = Join-Path -Path $repositoryRoot -ChildPath "tests/$suite"
            $paths = [string[]]@(Get-ChildItem -LiteralPath $suiteDirectory -Filter '*.Tests.ps1' -File -Recurse | ForEach-Object { $_.FullName })
            [System.Array]::Sort($paths, [System.StringComparer]::Ordinal)
            foreach ($path in $paths) {
                Get-WUDevTestFileCase -Path $path -Suite $suite
            }
        }
    )
    $duplicates = @($testCases | Group-Object -Property Id | Where-Object { $_.Count -gt 1 })
    if ($duplicates.Count -gt 0) {
        throw "Two test cases have the same ID: $(@($duplicates | ForEach-Object { $_.Name }) -join ', ')"
    }
    $testCases
}

function Get-WUDevTestCaseName {
    [CmdletBinding()]
    [OutputType([string])]
    param(
        [Parameter(Mandatory = $true)]
        [string]$English,

        [Parameter(Mandatory = $true)]
        [string]$Culture,

        [Parameter(Mandatory = $true)]
        [System.Collections.Generic.Dictionary[string, string]]$Name
    )

    # Names without a space, such as command names, are the same in every language.
    if ($Culture -eq 'en-US' -or $English -notmatch '\s') {
        return $English
    }
    if ($Name.ContainsKey($English)) {
        return $Name[$English]
    }
    $testCaseTranslationPlaceholder
}

function Read-WUDevTestCaseName {
    [CmdletBinding()]
    [OutputType([System.Collections.Generic.Dictionary[string, string]])]
    param()

    $names = [System.Collections.Generic.Dictionary[string, string]]::new([System.StringComparer]::Ordinal)
    if (-not (Test-Path -LiteralPath $testCaseNamePath -PathType Leaf)) {
        return , $names
    }

    $json = [System.IO.File]::ReadAllText($testCaseNamePath, [System.Text.Encoding]::UTF8) | ConvertFrom-Json
    foreach ($property in $json.PSObject.Properties) {
        $names[$property.Name] = [string]$property.Value
    }
    , $names
}

function ConvertTo-WUDevJsonString {
    [CmdletBinding()]
    [OutputType([string])]
    param(
        [Parameter(Mandatory = $true)]
        [AllowEmptyString()]
        [string]$Value
    )

    $builder = [System.Text.StringBuilder]::new('"')
    foreach ($character in $Value.ToCharArray()) {
        switch ($character) {
            '"' { [void]$builder.Append('\"') }
            '\' { [void]$builder.Append('\\') }
            "`n" { [void]$builder.Append('\n') }
            "`r" { [void]$builder.Append('\r') }
            "`t" { [void]$builder.Append('\t') }
            default {
                if ([int]$character -lt 0x20) {
                    [void]$builder.Append(('\u{0:x4}' -f [int]$character))
                } else {
                    [void]$builder.Append($character)
                }
            }
        }
    }
    [void]$builder.Append('"')
    $builder.ToString()
}

function Get-WUDevTestCaseSpecification {
    [CmdletBinding()]
    [OutputType([string])]
    param(
        [Parameter(Mandatory = $true)]
        [string]$Culture,

        [Parameter(Mandatory = $true)]
        [object[]]$TestCase,

        [Parameter(Mandatory = $true)]
        [System.Collections.Generic.Dictionary[string, string]]$Name
    )

    $allText = [System.IO.File]::ReadAllText($testCaseTextPath, [System.Text.Encoding]::UTF8) | ConvertFrom-Json
    $textProperty = $allText.PSObject.Properties[$Culture]
    if ($null -eq $textProperty) {
        throw "The test case specification text is not defined for the culture: $Culture"
    }
    $text = $textProperty.Value
    $lines = [System.Collections.Generic.List[string]]::new()
    foreach ($line in @("# $($text.Title)", '', [string]$text.LanguageLine, '', [string]$text.Introduction, '', "## $($text.ProcedureHeading)", '', [string]$text.Procedure, '', "## $($text.CasesHeading)")) {
        $lines.Add($line)
    }
    foreach ($suite in $testCaseSuites) {
        $suiteCases = @($TestCase | Where-Object { $_.Suite -eq $suite })
        if ($suiteCases.Count -eq 0) {
            continue
        }
        $lines.Add('')
        $lines.Add("### $($text.Suites.$suite)")
        $currentPath = $null
        foreach ($case in $suiteCases) {
            if ($case.RelativePath -ne $currentPath) {
                $currentPath = $case.RelativePath
                $lines.Add('')
                $lines.Add("#### [$(Split-Path -Path $currentPath -Leaf)](../../$currentPath)")
                $lines.Add('')
                $lines.Add('| ' + (@($text.Columns) -join ' | ') + ' |')
                $lines.Add('| --- | --- | --- | --- |')
            }

            $target = @(foreach ($part in $case.Target) { Get-WUDevTestCaseName -English $part -Culture $Culture -Name $Name }) -join ' > '
            $cells = @(
                $case.Id
                ConvertTo-WUDevMarkdownCell -Text $target
                ConvertTo-WUDevMarkdownCell -Text (Get-WUDevTestCaseName -English $case.Name -Culture $Culture -Name $Name)
                ConvertTo-WUDevMarkdownCell -Text (Format-WUDevTestInput -TestInput $case.TestInput -Text $text)
            )
            $lines.Add('| ' + ($cells -join ' | ') + ' |')
        }
    }

    ($lines -join "`n") + "`n"
}

function Update-WUDevTestCaseSpecification {
    [CmdletBinding(SupportsShouldProcess = $true)]
    param(
        [Parameter()]
        [switch]$Check
    )

    $testCases = @(Get-WUDevTestCase)
    $names = Read-WUDevTestCaseName
    $required = [System.Collections.Generic.HashSet[string]]::new([System.StringComparer]::Ordinal)
    foreach ($case in $testCases) {
        foreach ($part in @($case.Target) + @($case.Name)) {
            if ($part -match '\s') {
                [void]$required.Add($part)
            }
        }
    }
    $missing = @($required | Where-Object { -not $names.ContainsKey($_) })
    $stale = @(@($names.Keys) | Where-Object { -not $required.Contains($_) })
    $nameFile = Get-WUDevRelativePath -Path $testCaseNamePath
    if ($Check) {
        if ($missing.Count -gt 0 -or $stale.Count -gt 0) {
            throw "$nameFile does not match the test names. Run '.\dev.ps1 docs' and translate the new names: $(@($missing + $stale) -join ', ')"
        }
        $untranslated = @(@($names.Keys) | Where-Object { $names[$_] -eq $testCaseTranslationPlaceholder })
        if ($untranslated.Count -gt 0) {
            throw "Translate the test names marked $testCaseTranslationPlaceholder in $nameFile`: $($untranslated -join ', ')"
        }
    } elseif ($missing.Count -gt 0 -or $stale.Count -gt 0) {
        foreach ($key in $missing) {
            $names[$key] = $testCaseTranslationPlaceholder
        }
        foreach ($key in $stale) {
            [void]$names.Remove($key)
        }
        $keys = [string[]]@($names.Keys)
        [System.Array]::Sort($keys, [System.StringComparer]::Ordinal)
        $entries = @(foreach ($key in $keys) { '  {0}: {1}' -f (ConvertTo-WUDevJsonString -Value $key), (ConvertTo-WUDevJsonString -Value $names[$key]) })
        $json = "{`n" + ($entries -join ",`n") + "`n}`n"
        if ($PSCmdlet.ShouldProcess($testCaseNamePath, 'Write the Japanese test names')) {
            [System.IO.File]::WriteAllText($testCaseNamePath, $json, [System.Text.UTF8Encoding]::new($false))
        }
    }

    foreach ($culture in $commandHelpCultures.Keys) {
        $path = [System.IO.Path]::ChangeExtension($testCaseSpecificationPath, $null).TrimEnd('.') + $commandHelpCultures[$culture]
        $specification = Get-WUDevTestCaseSpecification -Culture $culture -TestCase $testCases -Name $names
        $expectedBytes = [System.Text.UTF8Encoding]::new($false).GetBytes($specification)
        $relativePath = Get-WUDevRelativePath -Path $path
        if ($Check) {
            if (-not (Test-Path -LiteralPath $path -PathType Leaf) -or -not [System.Linq.Enumerable]::SequenceEqual($expectedBytes, [System.IO.File]::ReadAllBytes($path))) {
                throw "$relativePath is out of date. Run '.\dev.ps1 docs' and commit the generated file."
            }
            continue
        }

        if ($PSCmdlet.ShouldProcess($path, 'Write the generated test case specification')) {
            [System.IO.File]::WriteAllBytes($path, $expectedBytes)
        }
    }
}

function Update-WUDevDocumentation {
    [CmdletBinding(SupportsShouldProcess = $true)]
    param(
        [Parameter()]
        [switch]$Check
    )

    Update-WUDevCommandHelp -ManifestPath $outputManifestPath -Directory $commandHelpDirectory -Check:$Check
    $commandNames = [string[]]@((Import-PowerShellDataFile -LiteralPath $outputManifestPath).FunctionsToExport)
    foreach ($culture in $commandHelpCultures.Keys) {
        $referencePath = [System.IO.Path]::ChangeExtension($commandReferencePath, $null).TrimEnd('.') + $commandHelpCultures[$culture]
        Update-CommandReference -Path $referencePath -HelpDirectory $commandHelpDirectory -Culture $culture -CommandName $commandNames -Check:$Check
    }
    Update-WUDevTestCaseSpecification -Check:$Check
}

function Invoke-NativeCommand {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$FilePath,

        [Parameter(Mandatory = $true)]
        [string[]]$ArgumentList,

        [Parameter()]
        [string]$WorkingDirectory = $repositoryRoot
    )

    $previousErrorActionPreference = $ErrorActionPreference
    Push-Location -LiteralPath $WorkingDirectory
    try {
        $ErrorActionPreference = 'Continue'
        $commandOutput = & $FilePath @ArgumentList 2>&1
        $exitCode = $LASTEXITCODE
    } finally {
        $ErrorActionPreference = $previousErrorActionPreference
        Pop-Location
    }

    if ($exitCode -ne 0) {
        $commandLine = "$FilePath $($ArgumentList -join ' ')"
        $commandMessage = @($commandOutput) -join [Environment]::NewLine
        throw "The command failed: $commandLine$([Environment]::NewLine)$commandMessage"
    }

    @($commandOutput | ForEach-Object { $_.ToString() })
}

function Get-RequiredApplication {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$Name,

        [Parameter(Mandatory = $true)]
        [string]$Purpose
    )

    Assert-WUDevCommand -Name $Name -Purpose $Purpose

    $Name
}

function ConvertTo-ReleaseVersion {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$Version
    )

    $versionPattern = '^(?<Base>(0|[1-9][0-9]*)\.(0|[1-9][0-9]*)\.(0|[1-9][0-9]*))(?:-(?<Prerelease>[0-9A-Za-z]+))?$'
    if ($Version -notmatch $versionPattern) {
        throw "Invalid release version: $Version"
    }

    [pscustomobject]@{
        BaseVersion = [version]$Matches['Base']
        Prerelease = [string]$Matches['Prerelease']
        Version = $Version
    }
}

function Compare-ReleaseVersion {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$ReferenceVersion,

        [Parameter(Mandatory = $true)]
        [string]$DifferenceVersion
    )

    $reference = ConvertTo-ReleaseVersion -Version $ReferenceVersion
    $difference = ConvertTo-ReleaseVersion -Version $DifferenceVersion
    $baseComparison = $reference.BaseVersion.CompareTo($difference.BaseVersion)
    if ($baseComparison -ne 0) {
        return [Math]::Sign($baseComparison)
    }

    $referenceIsStable = [string]::IsNullOrWhiteSpace($reference.Prerelease)
    $differenceIsStable = [string]::IsNullOrWhiteSpace($difference.Prerelease)
    if ($referenceIsStable -and $differenceIsStable) {
        return 0
    }
    if ($referenceIsStable) {
        return 1
    }
    if ($differenceIsStable) {
        return -1
    }

    [Math]::Sign([string]::Compare(
            $reference.Prerelease,
            $difference.Prerelease,
            [System.StringComparison]::OrdinalIgnoreCase
        ))
}

function Get-ReleaseManifestVersion {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [object]$Manifest
    )

    $moduleVersion = ''
    $privateData = $null
    if ($Manifest -is [System.Collections.IDictionary]) {
        if (-not $Manifest.Contains('ModuleVersion')) {
            throw 'The module manifest does not define ModuleVersion.'
        }
        $moduleVersion = [string]$Manifest['ModuleVersion']
        $privateData = $Manifest['PrivateData']
    } else {
        $moduleVersionProperty = $Manifest.PSObject.Properties['ModuleVersion']
        if ($null -eq $moduleVersionProperty) {
            $moduleVersionProperty = $Manifest.PSObject.Properties['Version']
        }
        if ($null -eq $moduleVersionProperty) {
            throw 'The module manifest does not define ModuleVersion.'
        }
        $moduleVersion = [string]$moduleVersionProperty.Value
        $privateDataProperty = $Manifest.PSObject.Properties['PrivateData']
        if ($null -ne $privateDataProperty) {
            $privateData = $privateDataProperty.Value
        }
    }

    $prerelease = ''
    if ($privateData -is [System.Collections.IDictionary] -and $privateData.Contains('PSData')) {
        $psData = $privateData['PSData']
        if ($psData -is [System.Collections.IDictionary] -and $psData.Contains('Prerelease')) {
            $prerelease = [string]$psData['Prerelease']
        }
    }

    $version = $moduleVersion
    if (-not [string]::IsNullOrWhiteSpace($prerelease)) {
        $version = "$moduleVersion-$prerelease"
    }
    (ConvertTo-ReleaseVersion -Version $version).Version
}

function Set-ReleaseVersion {
    [CmdletBinding(SupportsShouldProcess = $true)]
    param(
        [Parameter(Mandatory = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$Version,

        [Parameter()]
        [ValidateNotNullOrEmpty()]
        [string]$ManifestPath = $sourceManifestPath
    )

    $resolvedManifestPath = (Resolve-Path -LiteralPath $ManifestPath -ErrorAction Stop).Path
    $manifest = Import-PowerShellDataFile -LiteralPath $resolvedManifestPath
    if (-not $manifest.ContainsKey('ModuleVersion')) {
        throw "The module manifest does not define ModuleVersion: $resolvedManifestPath"
    }

    $currentVersion = Get-ReleaseManifestVersion -Manifest $manifest
    $releaseVersion = ConvertTo-ReleaseVersion -Version $Version
    if ((Compare-ReleaseVersion -ReferenceVersion $Version -DifferenceVersion $currentVersion) -le 0) {
        throw "Release version $Version must be greater than the current version $currentVersion."
    }

    $manifestText = [System.IO.File]::ReadAllText($resolvedManifestPath)
    $versionPattern = [regex]::new(
        "(?m)^(?<Prefix>[ `t]*ModuleVersion[ `t]*=[ `t]*)'(?<Version>[^']+)'(?<Suffix>[ `t]*)$"
    )
    $versionMatches = $versionPattern.Matches($manifestText)
    if ($versionMatches.Count -ne 1) {
        throw "Expected exactly one single-quoted ModuleVersion entry: $resolvedManifestPath"
    }

    $prereleasePattern = [regex]::new(
        "(?m)^(?<Prefix>[ `t]*Prerelease[ `t]*=[ `t]*)'(?<Prerelease>[^']*)'(?<Suffix>[ `t]*)$"
    )
    $prereleaseMatches = $prereleasePattern.Matches($manifestText)
    if ($prereleaseMatches.Count -ne 1) {
        throw "Expected exactly one single-quoted Prerelease entry: $resolvedManifestPath"
    }

    $updatedManifestText = $versionPattern.Replace(
        $manifestText,
        {
            param([System.Text.RegularExpressions.Match]$Match)

            $Match.Groups['Prefix'].Value + "'$($releaseVersion.BaseVersion)'" + $Match.Groups['Suffix'].Value
        }
    )
    $updatedManifestText = $prereleasePattern.Replace(
        $updatedManifestText,
        {
            param([System.Text.RegularExpressions.Match]$Match)

            $Match.Groups['Prefix'].Value + "'$($releaseVersion.Prerelease)'" + $Match.Groups['Suffix'].Value
        }
    )

    if ($PSCmdlet.ShouldProcess($resolvedManifestPath, "Set release version to $Version")) {
        $manifestEncoding = [System.Text.UTF8Encoding]::new($false)
        [System.IO.File]::WriteAllText($resolvedManifestPath, $updatedManifestText, $manifestEncoding)
    }

    [pscustomobject]@{
        ManifestPath = $resolvedManifestPath
        PreviousVersion = $currentVersion
        Version = $Version
    }
}

function Get-ReleaseIdentity {
    [CmdletBinding(DefaultParameterSetName = 'ManifestPath')]
    param(
        [Parameter(Mandatory = $true)]
        [string]$Branch,

        [Parameter(ParameterSetName = 'ManifestPath')]
        [ValidateNotNullOrEmpty()]
        [string]$ManifestPath = $sourceManifestPath,

        [Parameter(Mandatory = $true, ParameterSetName = 'ManifestVersion')]
        [ValidateNotNullOrEmpty()]
        [string]$ManifestVersion,

        [Parameter()]
        [AllowEmptyCollection()]
        [string[]]$ExistingTagName = @()
    )

    $branchPattern = '^release/(?<Version>(0|[1-9][0-9]*)\.(0|[1-9][0-9]*)\.(0|[1-9][0-9]*)(-[0-9A-Za-z]+)?)$'
    if ($Branch -notmatch $branchPattern) {
        throw "Invalid release branch: $Branch"
    }

    $version = $Matches['Version']
    $tagName = "v$version"

    $resolvedManifestPath = ''
    if ($PSCmdlet.ParameterSetName -eq 'ManifestPath') {
        $resolvedManifestPath = (Resolve-Path -LiteralPath $ManifestPath -ErrorAction Stop).Path
        $manifest = Import-PowerShellDataFile -LiteralPath $resolvedManifestPath
        if (-not $manifest.ContainsKey('ModuleVersion')) {
            throw "The module manifest does not define ModuleVersion: $resolvedManifestPath"
        }

        $ManifestVersion = Get-ReleaseManifestVersion -Manifest $manifest
    }

    if ($manifestVersion -ne $version) {
        throw "Release branch version $version does not match manifest version $manifestVersion."
    }

    $latestReleasedVersion = $null
    foreach ($existingTag in $ExistingTagName) {
        if (
            $existingTag -notmatch '^v(?<Version>(0|[1-9][0-9]*)\.(0|[1-9][0-9]*)\.(0|[1-9][0-9]*)(-[0-9A-Za-z]+)?)$'
        ) {
            continue
        }

        $existingVersion = $Matches['Version']
        if (
            $null -eq $latestReleasedVersion -or
            (Compare-ReleaseVersion -ReferenceVersion $existingVersion -DifferenceVersion $latestReleasedVersion) -gt 0
        ) {
            $latestReleasedVersion = $existingVersion
        }
    }
    if (
        $null -ne $latestReleasedVersion -and
        (Compare-ReleaseVersion -ReferenceVersion $version -DifferenceVersion $latestReleasedVersion) -lt 0
    ) {
        throw "Release version $version is older than existing tag v$latestReleasedVersion."
    }

    $parsedVersion = ConvertTo-ReleaseVersion -Version $version
    [pscustomobject]@{
        Version = $version
        TagName = $tagName
        ManifestPath = $resolvedManifestPath
        Prerelease = $parsedVersion.Prerelease
        IsPrerelease = -not [string]::IsNullOrWhiteSpace($parsedVersion.Prerelease)
    }
}

function Get-ReleasePublicationState {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$TagName,

        [Parameter(Mandatory = $true)]
        [string]$Version,

        [Parameter(Mandatory = $true)]
        [string]$ReleaseCommit,

        [Parameter()]
        [AllowEmptyString()]
        [string]$TagCommit = '',

        [switch]$GalleryExists,

        [switch]$GitHubReleaseExists
    )

    $tagExists = -not [string]::IsNullOrWhiteSpace($TagCommit)
    if ($tagExists -and $TagCommit -ne $ReleaseCommit) {
        throw "Tag $TagName does not point to release commit $ReleaseCommit."
    }

    if ($GalleryExists -and -not $tagExists) {
        throw "PowerShell Gallery version $Version exists without tag $TagName."
    }

    if ($GitHubReleaseExists -and (-not $tagExists -or -not $GalleryExists)) {
        throw "GitHub Release $TagName exists before its tag and Gallery publication are complete."
    }

    [pscustomobject]@{
        TagExists = $tagExists
        GalleryExists = [bool]$GalleryExists
        GitHubReleaseExists = [bool]$GitHubReleaseExists
    }
}

function Invoke-Bump {
    [CmdletBinding(SupportsShouldProcess = $true)]
    param(
        [Parameter(Mandatory = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$Version
    )

    ConvertTo-ReleaseVersion -Version $Version | Out-Null
    $tagName = "v$Version"
    $branchName = "release/$Version"
    $manifestStatusPath = 'src/PSWinUtil/PSWinUtil.psd1'
    $manifest = Import-PowerShellDataFile -LiteralPath $sourceManifestPath
    $currentVersion = Get-ReleaseManifestVersion -Manifest $manifest
    if ((Compare-ReleaseVersion -ReferenceVersion $Version -DifferenceVersion $currentVersion) -le 0) {
        throw "Release version $Version must be greater than the current version $currentVersion."
    }

    $git = Get-RequiredApplication -Name 'git' -Purpose 'Git creates and pushes the release branch.'
    $gh = Get-RequiredApplication -Name 'gh' -Purpose 'The GitHub CLI opens the release pull request.'

    $statusLines = @(
        Invoke-NativeCommand -FilePath $git -ArgumentList @('status', '--porcelain', '--untracked-files=no')
    )
    if ($statusLines.Count -gt 0) {
        throw "Commit or revert the working tree before preparing a release: $($statusLines -join ', ')"
    }

    $remoteTags = @(
        Invoke-NativeCommand -FilePath $git -ArgumentList @('ls-remote', '--tags', 'origin', "refs/tags/$tagName")
    )
    if ($remoteTags.Count -gt 0) {
        throw "The version was already released: $tagName"
    }

    $remoteBranches = @(
        Invoke-NativeCommand -FilePath $git -ArgumentList @('ls-remote', '--heads', 'origin', "refs/heads/$branchName")
    )
    if ($remoteBranches.Count -gt 0) {
        throw "The release branch already exists: $branchName"
    }

    $shouldProcessTarget = "$branchName and its pull request into master"
    $shouldProcessAction = "Set release version to $Version, push the branch, and open the pull request"
    if (-not $PSCmdlet.ShouldProcess($shouldProcessTarget, $shouldProcessAction)) {
        return
    }

    $result = Set-ReleaseVersion -Version $Version
    Write-Output -InputObject "Release version $($result.PreviousVersion) -> $($result.Version)"

    Invoke-NativeCommand -FilePath $git -ArgumentList @('switch', '--create', $branchName) | Out-Null
    Invoke-NativeCommand -FilePath $git -ArgumentList @('add', '--', $manifestStatusPath) | Out-Null
    Invoke-NativeCommand -FilePath $git -ArgumentList @('commit', '--message', "chore(release): $Version") | Out-Null
    Invoke-NativeCommand -FilePath $git -ArgumentList @('push', '--set-upstream', 'origin', $branchName) | Out-Null

    $pullRequestBody = @(
        '## Release'
        ''
        "- Version: $Version"
        "- Tag after merge: $tagName"
        '- Merging this pull request tags the merge commit, publishes to PowerShell Gallery, and publishes the GitHub Release.'
    ) -join [Environment]::NewLine

    $pullRequestOutput = @(
        Invoke-NativeCommand -FilePath $gh -ArgumentList @(
            'pr'
            'create'
            '--base'
            'master'
            '--head'
            $branchName
            '--title'
            "chore(release): $Version"
            '--body'
            $pullRequestBody
        )
    )
    foreach ($pullRequestLine in $pullRequestOutput) {
        Write-Output -InputObject $pullRequestLine
    }

    Write-Output -InputObject 'Approve and merge the pull request to publish the release.'
}

function Invoke-Release {
    [CmdletBinding(SupportsShouldProcess = $true)]
    param(
        [Parameter(Mandatory = $true)]
        [ValidatePattern('^[0-9a-fA-F]{40}$')]
        [string]$ReleaseCommit,

        [Parameter(Mandatory = $true)]
        [string]$Branch
    )

    $git = Get-RequiredApplication -Name 'git' -Purpose 'Git inspects the release commit and tags.'
    Invoke-NativeCommand -FilePath $git -ArgumentList @(
        'fetch', 'origin', '+refs/heads/master:refs/remotes/origin/master', '--tags'
    ) | Out-Null

    Invoke-NativeCommand -FilePath $git -ArgumentList @('cat-file', '-e', "$ReleaseCommit^{commit}") | Out-Null
    $headOutput = @(Invoke-NativeCommand -FilePath $git -ArgumentList @('rev-parse', 'HEAD'))
    $headCommit = ($headOutput -join '').Trim()
    if ($headCommit -ne $ReleaseCommit) {
        throw "Checked out commit $headCommit does not match release commit $ReleaseCommit."
    }

    $statusLines = @(
        Invoke-NativeCommand -FilePath $git -ArgumentList @('status', '--porcelain', '--untracked-files=no')
        Invoke-NativeCommand -FilePath $git -ArgumentList @('ls-files', '--others', '--exclude-standard', '--', 'src')
    )
    if ($statusLines.Count -gt 0) {
        throw 'The release checkout contains uncommitted changes. Build and publish the committed source.'
    }

    Invoke-NativeCommand -FilePath $git -ArgumentList @(
        'merge-base', '--is-ancestor', $ReleaseCommit, 'origin/master'
    ) | Out-Null

    $manifest = Get-ReleaseManifest -GitPath $git -ReleaseCommit $ReleaseCommit
    $manifestVersion = Get-ReleaseManifestVersion -Manifest $manifest
    $existingTagNames = @(Invoke-NativeCommand -FilePath $git -ArgumentList @('tag', '--list', 'v*'))
    $identity = Get-ReleaseIdentity -Branch $Branch -ManifestVersion $manifestVersion -ExistingTagName $existingTagNames
    $state = Get-RemoteReleaseState -ReleaseCommit $ReleaseCommit -Version $identity.Version

    $publicationParameters = @{
        ReleaseCommit = $ReleaseCommit
        Version = $identity.Version
        State = $state
        ModuleDirectory = $outputModuleDirectory
        ArtifactPath = Join-Path -Path $repositoryRoot -ChildPath "PSWinUtil-$($identity.Version).zip"
    }
    Invoke-ReleasePublish @publicationParameters
}

function Get-ReleaseManifest {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$GitPath,

        [Parameter(Mandatory = $true)]
        [ValidatePattern('^[0-9a-fA-F]{40}$')]
        [string]$ReleaseCommit
    )

    $manifestLines = @(Invoke-NativeCommand -FilePath $GitPath -ArgumentList @(
            'show', "${ReleaseCommit}:src/PSWinUtil/PSWinUtil.psd1"
        ))
    $tokens = $null
    $parseErrors = $null
    $ast = [System.Management.Automation.Language.Parser]::ParseInput(
        ($manifestLines -join "`n"), [ref]$tokens, [ref]$parseErrors
    )
    if (@($parseErrors).Count -gt 0) {
        throw "The manifest at release commit $ReleaseCommit contains syntax errors."
    }

    $ast.GetScriptBlock().CheckRestrictedLanguage([string[]]@(), [string[]]@(), $false)
    if (@($ast.EndBlock.Statements).Count -ne 1) {
        throw "The manifest at release commit $ReleaseCommit must contain one data table."
    }
    $manifestStatement = $ast.EndBlock.Statements | Select-Object -First 1
    if (
        $manifestStatement -isnot [System.Management.Automation.Language.PipelineAst] -or
        $manifestStatement.PipelineElements.Count -ne 1 -or
        ($manifestStatement.PipelineElements | Select-Object -First 1) -isnot [System.Management.Automation.Language.CommandExpressionAst] -or
        ($manifestStatement.PipelineElements | Select-Object -First 1).Expression -isnot [System.Management.Automation.Language.HashtableAst]
    ) {
        throw "The manifest at release commit $ReleaseCommit must contain one data table."
    }
    $manifest = ($manifestStatement.PipelineElements | Select-Object -First 1).Expression.SafeGetValue()
    if ($manifest -isnot [hashtable] -or -not $manifest.ContainsKey('ModuleVersion')) {
        throw "The manifest at release commit $ReleaseCommit does not define ModuleVersion."
    }

    $manifest
}

function Test-GalleryPublication {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$Version
    )

    $parsedVersion = ConvertTo-ReleaseVersion -Version $Version
    $findParameters = @{
        Name = 'PSWinUtil'
        Version = "[$Version]"
        Repository = 'PSGallery'
        ErrorAction = 'Stop'
    }
    if (-not [string]::IsNullOrWhiteSpace($parsedVersion.Prerelease)) {
        $findParameters.Prerelease = $true
    }

    try {
        $resource = Find-PSResource @findParameters
    } catch {
        if ($_.FullyQualifiedErrorId -eq 'PackageNotFound,Microsoft.PowerShell.PSResourceGet.Cmdlets.FindPSResource') {
            return $false
        }

        throw
    }

    $null -ne $resource
}

function Test-GitHubRelease {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$GhPath,

        [Parameter(Mandatory = $true)]
        [string]$TagName,

        [Parameter()]
        [switch]$Prerelease
    )

    $releaseJson = @(Invoke-NativeCommand -FilePath $GhPath -ArgumentList @(
            'api', '--paginate', '--slurp', 'repos/{owner}/{repo}/releases?per_page=100'
        )) -join "`n"
    $releasePages = ConvertFrom-Json -InputObject $releaseJson -ErrorAction Stop
    foreach ($page in $releasePages) {
        foreach ($release in $page) {
            if ($release.tag_name -ne $TagName) {
                continue
            }
            if ($release.draft) {
                throw "GitHub Release $TagName is a draft. Publish or remove the draft before retrying."
            }
            $prereleaseProperty = $release.PSObject.Properties['prerelease']
            $releaseIsPrerelease = $null -ne $prereleaseProperty -and [bool]$prereleaseProperty.Value
            if ($releaseIsPrerelease -ne [bool]$Prerelease) {
                throw "GitHub Release $TagName has an incorrect prerelease state."
            }

            return $true
        }
    }

    $false
}

function Get-RemoteReleaseState {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$ReleaseCommit,

        [Parameter(Mandatory = $true)]
        [string]$Version
    )

    $tagName = "v$Version"
    $parsedVersion = ConvertTo-ReleaseVersion -Version $Version
    $isPrerelease = -not [string]::IsNullOrWhiteSpace($parsedVersion.Prerelease)
    $git = Get-RequiredApplication -Name 'git' -Purpose 'Git reports whether the release tag exists.'
    $gh = Get-RequiredApplication -Name 'gh' -Purpose 'The GitHub CLI reports whether the release exists.'

    $remoteTagLines = @(Invoke-NativeCommand -FilePath $git -ArgumentList @(
            'ls-remote', '--tags', 'origin', "refs/tags/$tagName", "refs/tags/$tagName^{}"
        ))
    $tagCommit = ''
    foreach ($line in $remoteTagLines) {
        $parts = $line -split '\s+', 2
        if ($parts[1] -eq "refs/tags/$tagName^{}") {
            $tagCommit = ($parts | Select-Object -First 1)
            break
        }
        $tagCommit = ($parts | Select-Object -First 1)
    }

    Import-RequiredModule -Name 'Microsoft.PowerShell.PSResourceGet'
    $galleryExists = Test-GalleryPublication -Version $Version
    $gitHubReleaseExists = Test-GitHubRelease -GhPath $gh -TagName $tagName -Prerelease:$isPrerelease

    $publicationStateParameters = @{
        TagName = $tagName
        Version = $Version
        ReleaseCommit = $ReleaseCommit
        TagCommit = $tagCommit
        GalleryExists = $galleryExists
        GitHubReleaseExists = $gitHubReleaseExists
    }
    Get-ReleasePublicationState @publicationStateParameters
}

function Invoke-ReleasePack {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$ModuleDirectory,

        [Parameter(Mandatory = $true)]
        [string]$ArtifactPath
    )

    if (Test-Path -LiteralPath $ArtifactPath) {
        Remove-Item -LiteralPath $ArtifactPath -Force
    }

    Compress-Archive -LiteralPath $ModuleDirectory -DestinationPath $ArtifactPath -CompressionLevel Optimal
}

function Invoke-ReleasePublish {
    [CmdletBinding(SupportsShouldProcess = $true)]
    param(
        [Parameter(Mandatory = $true)]
        [string]$ReleaseCommit,

        [Parameter(Mandatory = $true)]
        [string]$Version,

        [Parameter(Mandatory = $true)]
        [psobject]$State,

        [Parameter(Mandatory = $true)]
        [string]$ModuleDirectory,

        [Parameter(Mandatory = $true)]
        [string]$ArtifactPath
    )

    $tagName = "v$Version"
    if ($State.GitHubReleaseExists) {
        return [pscustomobject]@{
            Version = $Version
            TagName = $tagName
            ArtifactPath = ''
        }
    }

    $manifestPath = Join-Path -Path $ModuleDirectory -ChildPath 'PSWinUtil.psd1'
    if (-not (Test-Path -LiteralPath $manifestPath -PathType Leaf)) {
        throw "Build the module before publishing a release: $ModuleDirectory"
    }

    $builtManifest = Test-ModuleManifest -Path $manifestPath -ErrorAction Stop
    $builtVersion = Get-ReleaseManifestVersion -Manifest $builtManifest
    if ($builtVersion -ne $Version) {
        throw "Built version $builtVersion does not match the release version $Version."
    }

    $git = Get-RequiredApplication -Name 'git' -Purpose 'Git creates and pushes the release tag.'
    $gh = Get-RequiredApplication -Name 'gh' -Purpose 'The GitHub CLI publishes the GitHub Release.'
    $localTagNames = @(Invoke-NativeCommand -FilePath $git -ArgumentList @('tag', '--list', $tagName))
    if ($localTagNames.Count -gt 0) {
        $localTagCommit = @(Invoke-NativeCommand -FilePath $git -ArgumentList @(
                'rev-parse', '--verify', "$tagName^{commit}"
            )) -join ''
        if ($localTagCommit.Trim() -ne $ReleaseCommit) {
            throw "Local tag $tagName does not point to release commit $ReleaseCommit."
        }
    }

    $action = 'Pack the module and complete its tag, PowerShell Gallery, and GitHub Release publication'
    if (-not $PSCmdlet.ShouldProcess("PSWinUtil $Version at $ReleaseCommit", $action)) {
        return
    }

    if (-not $State.GalleryExists -and [string]::IsNullOrWhiteSpace($env:PSGALLERY_API_KEY)) {
        throw 'Set the PSGALLERY_API_KEY environment variable before publishing to PowerShell Gallery.'
    }

    Invoke-ReleasePack -ModuleDirectory $ModuleDirectory -ArtifactPath $ArtifactPath

    if (-not $State.TagExists) {
        if ($localTagNames.Count -eq 0) {
            Invoke-NativeCommand -FilePath $git -ArgumentList @(
                'tag', '--annotate', $tagName, '--message', "PSWinUtil $Version", $ReleaseCommit
            ) | Out-Null
        }
        Invoke-NativeCommand -FilePath $git -ArgumentList @('push', 'origin', "refs/tags/$tagName") | Out-Null
    }

    if (-not $State.GalleryExists) {
        Import-RequiredModule -Name 'Microsoft.PowerShell.PSResourceGet'
        Publish-PSResource -Path $ModuleDirectory -Repository 'PSGallery' -ApiKey $env:PSGALLERY_API_KEY -ErrorAction Stop | Out-Null

        Wait-GalleryPublication -Version $Version
    }

    $releaseArguments = @(
        'release', 'create', $tagName, $ArtifactPath, '--verify-tag', '--title', $Version, '--generate-notes'
    )
    $parsedVersion = ConvertTo-ReleaseVersion -Version $Version
    if (-not [string]::IsNullOrWhiteSpace($parsedVersion.Prerelease)) {
        $releaseArguments += '--prerelease'
    }
    Invoke-NativeCommand -FilePath $gh -ArgumentList $releaseArguments | Out-Null

    [pscustomobject]@{
        Version = $Version
        TagName = $tagName
        ArtifactPath = $ArtifactPath
    }
}

function Wait-GalleryPublication {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$Version,

        [Parameter()]
        [ValidateRange(1, 120)]
        [int]$MaximumAttempt = 12,

        [Parameter()]
        [ValidateRange(0, 300)]
        [int]$RetryDelaySecond = 10
    )

    Import-RequiredModule -Name 'Microsoft.PowerShell.PSResourceGet'
    for ($attempt = 1; $attempt -le $MaximumAttempt; $attempt++) {
        if (Test-GalleryPublication -Version $Version) {
            return
        }

        if ($attempt -lt $MaximumAttempt) {
            Start-Sleep -Seconds $RetryDelaySecond
        }
    }

    throw "PowerShell Gallery did not expose PSWinUtil $Version within the expected time."
}

function Invoke-WUDevVerify {
    Import-RequiredModule -Name 'PSScriptAnalyzer'
    Import-RequiredModule -Name 'ModuleBuilder'
    Import-RequiredModule -Name 'Pester'
    Assert-WUDevSource
    Invoke-WUDevFormat -Check
    Invoke-WUDevAnalyze
    Invoke-WUDevBuild
    Assert-WUDevOutput
    Invoke-WUDevTest -SelectedTestType 'all' -SkipBuild
}

switch ($Command) {
    'setup' {
        Install-WUDevModule
    }
    'format' {
        Assert-WUDevSource
        Import-RequiredModule -Name 'PSScriptAnalyzer'
        Invoke-WUDevFormat
    }
    'analyze' {
        Assert-WUDevSource
        Import-RequiredModule -Name 'PSScriptAnalyzer'
        Invoke-WUDevAnalyze
    }
    'lint' {
        Import-RequiredModule -Name 'PSScriptAnalyzer'
        Assert-WUDevSource
        Invoke-WUDevFormat -Check
        Invoke-WUDevAnalyze
    }
    'build' {
        Assert-WUDevSource
        Import-RequiredModule -Name 'ModuleBuilder'
        Invoke-WUDevBuild
    }
    'import' {
        Invoke-WUDevImport
    }
    'docs' {
        if (-not [string]::IsNullOrWhiteSpace($Argument) -and $Argument -ne 'check') {
            throw "The docs command accepts only 'check' as an argument."
        }

        Assert-WUDevSource
        Import-RequiredModule -Name 'ModuleBuilder'
        Invoke-WUDevBuild
        Update-WUDevDocumentation -Check:($Argument -eq 'check')
    }
    'test' {
        $selectedTestType = 'all'
        if (-not [string]::IsNullOrWhiteSpace($Argument)) {
            $selectedTestType = $Argument
        }
        if ($selectedTestType -notin @('unit', 'integration', 'tidy', 'tools', 'all')) {
            throw "The test command accepts unit, integration, tidy, tools, or all: $selectedTestType"
        }

        Assert-WUDevSource
        Import-RequiredModule -Name 'ModuleBuilder'
        Import-RequiredModule -Name 'Pester'
        Invoke-WUDevTest -SelectedTestType $selectedTestType -Coverage:$Coverage
    }
    'test-online-integration' {
        Assert-WUDevSource
        Import-RequiredModule -Name 'ModuleBuilder'
        Import-RequiredModule -Name 'Pester'
        Invoke-WUDevNetworkIntegrationTest
    }
    'test-network-integration' {
        Assert-WUDevSource
        Import-RequiredModule -Name 'ModuleBuilder'
        Import-RequiredModule -Name 'Pester'
        Invoke-WUDevNetworkIntegrationTest
    }
    'verify' {
        Invoke-WUDevVerify
    }
    'ci' {
        Invoke-WUDevVerify
    }
    'bump' {
        if ([string]::IsNullOrWhiteSpace($Argument)) {
            throw 'The bump command requires a version. Example: .\dev.ps1 bump 1.2.3'
        }

        Invoke-Bump -Version $Argument
    }
    'release' {
        if ([string]::IsNullOrWhiteSpace($Argument)) {
            throw 'The release command requires the merged release commit.'
        }
        if ([string]::IsNullOrWhiteSpace($Branch)) {
            throw 'The release command requires the release branch with -Branch.'
        }

        Invoke-Release -ReleaseCommit $Argument -Branch $Branch
    }
}
