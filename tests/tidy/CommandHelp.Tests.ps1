BeforeDiscovery {
    $repositoryRoot = Split-Path -Path (Split-Path -Path $PSScriptRoot -Parent) -Parent
    $helpDirectory = Join-Path -Path $repositoryRoot -ChildPath 'docs/reference/commands'

    $script:CommandNames = @(
        Get-ChildItem -LiteralPath $helpDirectory -Filter '*.md' -File |
            Where-Object { $_.Name -notlike '*.ja.md' } |
            ForEach-Object { $_.BaseName }
    )
    $script:Cultures = @(
        @{ Culture = 'en-US' }
        @{ Culture = 'ja-JP' }
    )
}

BeforeAll {
    $repositoryRoot = Split-Path -Path (Split-Path -Path $PSScriptRoot -Parent) -Parent
    . (Join-Path -Path $repositoryRoot -ChildPath 'dev.ps1')
    $script:ManifestPath = Join-Path -Path $repositoryRoot -ChildPath 'output/PSWinUtil/PSWinUtil.psd1'
    $script:HelpDirectory = Join-Path -Path $repositoryRoot -ChildPath 'docs/reference/commands'
    $script:CommonParameterNames = @(
        'Verbose'
        'Debug'
        'ErrorAction'
        'WarningAction'
        'InformationAction'
        'ErrorVariable'
        'WarningVariable'
        'InformationVariable'
        'OutVariable'
        'OutBuffer'
        'PipelineVariable'
        'ProgressAction'
        'WhatIf'
        'Confirm'
    )

    function Get-BuiltCommandHelp {
        param(
            [Parameter(Mandatory)]
            [string]$Culture
        )

        # Get-Help reads the help file of the current UI culture. The culture applies only inside this script block.
        $cultureInfo = [System.Globalization.CultureInfo]::GetCultureInfo($Culture)
        & {
            [System.Threading.Thread]::CurrentThread.CurrentUICulture = $cultureInfo
            Get-Module -Name 'PSWinUtil' -All | Remove-Module -Force
            Import-Module -Name $script:ManifestPath -Force -ErrorAction Stop
            $help = [ordered]@{}
            # Get-Help is slow in Windows PowerShell 5.1, so the checks share the help read here.
            foreach ($functionName in (Get-Module -Name 'PSWinUtil' -ErrorAction Stop).ExportedFunctions.Keys) {
                $help[$functionName] = Get-Help -Name "PSWinUtil\$functionName" -Full
            }
            $help
        }
    }

    function Test-NonAsciiText {
        param(
            [AllowEmptyString()]
            [string]$Text
        )

        $Text -match '[^\x00-\x7F]'
    }

    function Get-ExampleCode {
        param(
            [Parameter(Mandatory)]
            [string]$Remarks
        )

        @([regex]::Matches($Remarks, '(?s)```[^\n]*\n(.*?)\n```') | ForEach-Object { $_.Groups[1].Value })
    }

    function Get-ExampleText {
        param(
            [Parameter(Mandatory)]
            [string]$Remarks
        )

        ([regex]::Replace($Remarks, '(?s)```.*?```', '')).Trim()
    }

    Import-WUDevPlatyPS
}

Describe 'Command help sources' {
    It 'match the exported commands, their parameters, and the generated command tables' {
        Update-WUDevDocumentation -Check
    }
}

Describe 'Built command help in <Culture>' -ForEach $script:Cultures {
    BeforeAll {
        $script:Help = Get-BuiltCommandHelp -Culture $Culture
    }

    It 'is complete for every exported function' {
        $script:Help.Count | Should -BeGreaterThan 0
        foreach ($functionName in $script:Help.Keys) {
            $help = $script:Help[$functionName]

            $help.Synopsis | Should -Not -BeNullOrEmpty -Because "$functionName must have a synopsis"
            @($help.Description).Count | Should -BeGreaterThan 0 -Because "$functionName must have a description"
            @($help.Examples.Example).Count | Should -BeGreaterThan 0 -Because "$functionName must have an example"
            foreach ($example in @($help.Examples.Example)) {
                [string]$example.Code | Should -Not -BeNullOrEmpty -Because "$functionName examples must have code"
            }
            # Get-Help leaves out the relatedLinks property when the help has no related links.
            $relatedLinks = $help.PSObject.Properties['relatedLinks']
            $links = if ($null -eq $relatedLinks) { @() } else { @($relatedLinks.Value.navigationLink) }
            foreach ($link in $links) {
                [string]$link.Uri | Should -Not -BeNullOrEmpty -Because "$functionName must not list a related link without a URI"
            }

            $command = Get-Command -Name $functionName -Module 'PSWinUtil'
            foreach ($parameterName in $command.Parameters.Keys) {
                if ($command.Parameters[$parameterName].IsDynamic -or $parameterName -in $script:CommonParameterNames) {
                    continue
                }

                $parameterHelp = @($help.Parameters.Parameter | Where-Object { $_.Name -eq $parameterName })
                $parameterHelp.Count | Should -Be 1 -Because "$functionName must document $parameterName"
                ($parameterHelp | Select-Object -First 1).Description | Should -Not -BeNullOrEmpty
            }
        }
    }
}

Describe 'Built Japanese command help' {
    BeforeAll {
        $script:EnglishHelp = Get-BuiltCommandHelp -Culture 'en-US'
        $script:JapaneseHelp = Get-BuiltCommandHelp -Culture 'ja-JP'
    }

    It 'is read from the ja-JP help file for every exported function' {
        foreach ($functionName in $script:EnglishHelp.Keys) {
            $japaneseSynopsis = [string]$script:JapaneseHelp[$functionName].Synopsis

            Test-NonAsciiText -Text $japaneseSynopsis | Should -BeTrue -Because "$functionName must have a Japanese synopsis"
            $japaneseSynopsis | Should -Not -Be ([string]$script:EnglishHelp[$functionName].Synopsis)
        }
    }

    It 'falls back to English for another culture' {
        $otherHelp = Get-BuiltCommandHelp -Culture 'fr-FR'

        foreach ($functionName in $script:EnglishHelp.Keys) {
            [string]$otherHelp[$functionName].Synopsis | Should -BeExactly ([string]$script:EnglishHelp[$functionName].Synopsis)
        }
    }
}

Describe 'Japanese help of <_>' -ForEach $script:CommandNames {
    BeforeAll {
        $script:English = Import-MarkdownCommandHelp -Path (Join-Path -Path $script:HelpDirectory -ChildPath "$_.md")
        $script:Japanese = Import-MarkdownCommandHelp -Path (Join-Path -Path $script:HelpDirectory -ChildPath "$_.ja.md")
    }

    It 'has no placeholders in either language' {
        $englishText = [System.IO.File]::ReadAllText((Join-Path -Path $script:HelpDirectory -ChildPath "$_.md"), [System.Text.Encoding]::UTF8)
        $japaneseText = [System.IO.File]::ReadAllText((Join-Path -Path $script:HelpDirectory -ChildPath "$_.ja.md"), [System.Text.Encoding]::UTF8)

        $englishText | Should -Not -Match '\{\{'
        $japaneseText | Should -Not -Match '\{\{'
    }

    It 'translates the synopsis, description, parameters, and examples' {
        Test-NonAsciiText -Text $script:Japanese.Synopsis | Should -BeTrue -Because 'the synopsis must be translated'
        Test-NonAsciiText -Text $script:Japanese.Description | Should -BeTrue -Because 'the description must be translated'
        foreach ($parameter in $script:Japanese.Parameters) {
            Test-NonAsciiText -Text $parameter.Description | Should -BeTrue -Because "parameter $($parameter.Name) must be translated"
        }

        @($script:Japanese.Examples).Count | Should -Be @($script:English.Examples).Count
        for ($index = 0; $index -lt @($script:English.Examples).Count; $index++) {
            $englishRemarks = $script:English.Examples[$index].Remarks
            $japaneseRemarks = $script:Japanese.Examples[$index].Remarks

            Get-ExampleCode -Remarks $japaneseRemarks | Should -Be (Get-ExampleCode -Remarks $englishRemarks) -Because "example $($index + 1) must keep the English code"
            if (Get-ExampleText -Remarks $englishRemarks) {
                Test-NonAsciiText -Text (Get-ExampleText -Remarks $japaneseRemarks) | Should -BeTrue -Because "example $($index + 1) must be translated"
            }
        }
    }

    It 'keeps the input, output, and notes structure of the English help' {
        # dev.ps1 enables strict mode, which rejects member enumeration on an empty list.
        @($script:Japanese.Inputs | ForEach-Object { $_.Typename }) | Should -Be @($script:English.Inputs | ForEach-Object { $_.Typename })
        @($script:Japanese.Outputs | ForEach-Object { $_.Typename }) | Should -Be @($script:English.Outputs | ForEach-Object { $_.Typename })
        [string]::IsNullOrWhiteSpace($script:Japanese.Notes) | Should -Be ([string]::IsNullOrWhiteSpace($script:English.Notes))
        @($script:Japanese.RelatedLinks | ForEach-Object { $_.Uri }) | Should -Be @($script:English.RelatedLinks | ForEach-Object { $_.Uri })
    }
}
