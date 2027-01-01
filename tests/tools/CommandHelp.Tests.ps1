BeforeAll {
    $repositoryRoot = Split-Path -Path (Split-Path -Path $PSScriptRoot -Parent) -Parent
    . (Join-Path -Path $repositoryRoot -ChildPath 'dev.ps1')
    $script:Utf8 = [System.Text.UTF8Encoding]::new($false)
    # Windows PowerShell 5.1 reads script files without a BOM as the ANSI code page, so build Japanese text from code points.
    $script:JapaneseWord = -join [char[]]@(0x65E5, 0x672C, 0x8A9E)

    function Write-Utf8File {
        param(
            [Parameter(Mandatory)]
            [string]$Path,

            [Parameter(Mandatory)]
            [AllowEmptyString()]
            [string]$Text
        )

        [System.IO.File]::WriteAllText($Path, $Text, $script:Utf8)
    }

    function ConvertTo-HelpMarkdown {
        param(
            [Parameter(Mandatory)]
            [string]$Synopsis
        )

        "---`ntitle: fixture`n---`n`n# Fixture`n`n## SYNOPSIS`n`n$Synopsis`n`n## SYNTAX`n"
    }
}

Describe 'Command reference generation' {
    BeforeEach {
        $script:FixtureDirectory = Join-Path -Path $TestDrive -ChildPath ([guid]::NewGuid().ToString('N'))
        $script:HelpFixtureDirectory = Join-Path -Path $script:FixtureDirectory -ChildPath 'commands'
        $null = New-Item -Path $script:HelpFixtureDirectory -ItemType Directory
        $script:ReferencePath = Join-Path -Path $script:FixtureDirectory -ChildPath 'commands.md'
        $script:Template = "# Reference`n`nIntroduction.`n`n| Command | Synopsis |`n| --- | --- |`n| old | row |`n`nTrailer.`n"
        Write-Utf8File -Path $script:ReferencePath -Text $script:Template
        Write-Utf8File -Path (Join-Path -Path $script:HelpFixtureDirectory -ChildPath 'Get-Zulu.md') -Text (ConvertTo-HelpMarkdown -Synopsis 'Gets the last item.')
        Write-Utf8File -Path (Join-Path -Path $script:HelpFixtureDirectory -ChildPath 'Get-Alpha.md') -Text (ConvertTo-HelpMarkdown -Synopsis "Gets the first | item.`nContinues on another line.")
        Write-Utf8File -Path (Join-Path -Path $script:HelpFixtureDirectory -ChildPath 'Get-Alpha.ja.md') -Text (ConvertTo-HelpMarkdown -Synopsis $script:JapaneseWord)
        Write-Utf8File -Path (Join-Path -Path $script:HelpFixtureDirectory -ChildPath 'Get-Zulu.ja.md') -Text (ConvertTo-HelpMarkdown -Synopsis 'Z')
        $script:ReferenceParameters = @{
            Path = $script:ReferencePath
            HelpDirectory = $script:HelpFixtureDirectory
            Culture = 'en-US'
            CommandName = @('Get-Zulu', 'Get-Alpha')
        }
    }

    It 'replaces only the table rows, in ordinal order with escaped synopses' {
        $reference = Get-CommandReference @script:ReferenceParameters

        $reference | Should -BeExactly (
            "# Reference`n`nIntroduction.`n`n| Command | Synopsis |`n| --- | --- |`n" +
            "| [``Get-Alpha``](commands/Get-Alpha.md) | Gets the first &#124; item.<br>Continues on another line. |`n" +
            "| [``Get-Zulu``](commands/Get-Zulu.md) | Gets the last item. |`n`nTrailer.`n"
        )
    }

    It 'links the Japanese help files for the ja-JP culture' {
        $parameters = $script:ReferenceParameters.Clone()
        $parameters.Culture = 'ja-JP'
        $reference = Get-CommandReference @parameters

        $reference | Should -Match ([regex]::Escape("| [``Get-Alpha``](commands/Get-Alpha.ja.md) | $script:JapaneseWord |"))
        $reference | Should -Match ([regex]::Escape('| [`Get-Zulu`](commands/Get-Zulu.ja.md) | Z |'))
    }

    It 'rejects a command without a help file' {
        $parameters = $script:ReferenceParameters.Clone()
        $parameters.CommandName = @('Get-Missing')

        { Get-CommandReference @parameters } | Should -Throw '*was not found*'
    }

    It 'rejects a help file without a synopsis' {
        Write-Utf8File -Path (Join-Path -Path $script:HelpFixtureDirectory -ChildPath 'Get-Zulu.md') -Text (ConvertTo-HelpMarkdown -Synopsis ' ')

        { Get-CommandReference @script:ReferenceParameters } | Should -Throw '*has no synopsis*'
    }

    It 'rejects a document without exactly one command table' -TestCases @(
        @{ Template = "# Reference`n" }
        @{ Template = "| --- | --- |`n`n| --- | --- |`n" }
    ) {
        param($Template)

        Write-Utf8File -Path $script:ReferencePath -Text $Template

        { Get-CommandReference @script:ReferenceParameters } | Should -Throw '*exactly one two-column table*'
    }

    It 'writes UTF-8 without BOM and keeps a matching file during checks' {
        Update-CommandReference @script:ReferenceParameters
        $expectedBytes = $script:Utf8.GetBytes((Get-CommandReference @script:ReferenceParameters))
        [System.Linq.Enumerable]::SequenceEqual([System.IO.File]::ReadAllBytes($script:ReferencePath), $expectedBytes) | Should -BeTrue
        $originalTime = [datetime]::new(2000, 1, 1, 0, 0, 0, [DateTimeKind]::Utc)
        [System.IO.File]::SetLastWriteTimeUtc($script:ReferencePath, $originalTime)

        Update-CommandReference @script:ReferenceParameters -Check

        [System.IO.File]::GetLastWriteTimeUtc($script:ReferencePath) | Should -Be $originalTime
    }

    It 'rejects a stale table and byte differences without rewriting the file' -TestCases @(
        @{ Difference = 'Rows' }
        @{ Difference = 'CRLF' }
        @{ Difference = 'BOM' }
    ) {
        param($Difference)

        $reference = Get-CommandReference @script:ReferenceParameters
        $bytes = switch ($Difference) {
            'Rows' { $script:Utf8.GetBytes($script:Template) }
            'CRLF' { $script:Utf8.GetBytes($reference.Replace("`n", "`r`n")) }
            'BOM' { [byte[]](0xEF, 0xBB, 0xBF) + $script:Utf8.GetBytes($reference) }
        }
        [System.IO.File]::WriteAllBytes($script:ReferencePath, [byte[]]$bytes)

        { Update-CommandReference @script:ReferenceParameters -Check } | Should -Throw '*out of date*'
        [System.Linq.Enumerable]::SequenceEqual([System.IO.File]::ReadAllBytes($script:ReferencePath), [byte[]]$bytes) | Should -BeTrue
    }
}

Describe 'Command help files' {
    BeforeEach {
        $script:FixtureDirectory = Join-Path -Path $TestDrive -ChildPath ([guid]::NewGuid().ToString('N'))
        $null = New-Item -Path $script:FixtureDirectory -ItemType Directory
    }

    It 'separates the English and Japanese files and sorts them in ordinal order' {
        foreach ($name in @('b.md', 'A.md', 'a.ja.md', 'B.ja.md', 'notes.txt')) {
            Write-Utf8File -Path (Join-Path -Path $script:FixtureDirectory -ChildPath $name) -Text ''
        }

        @(Get-WUDevCommandHelpFile -Directory $script:FixtureDirectory -Culture 'en-US').Name | Should -Be @('A.md', 'b.md')
        @(Get-WUDevCommandHelpFile -Directory $script:FixtureDirectory -Culture 'ja-JP').Name | Should -Be @('B.ja.md', 'a.ja.md')
        { Get-WUDevCommandHelpFile -Directory $script:FixtureDirectory -Culture 'fr-FR' } | Should -Throw '*not written for the culture*'
    }

    It 'normalizes the PlatyPS output for the <Culture> culture' -TestCases @(
        @{ Culture = 'en-US' }
        @{ Culture = 'ja-JP' }
    ) {
        param($Culture)

        $commonParameters = [string](Get-WUDevCommandHelpText -Culture $Culture).CommonParameters
        $text = [string][char]0xFEFF + (
            "# Get-Alpha`r`n`r`n## SYNTAX`r`n`r`n## ALIASES`r`n`r`nThis cmdlet has the following aliases,`r`n  {{Insert list of aliases}}`r`n`r`n" +
            "## DESCRIPTION`r`n`r`n`r`n`r`nText.`r`n`r`n### CommonParameters`r`n`r`nEnglish paragraph.`r`nSecond line.`r`n`r`n## INPUTS`r`n`r`n" +
            "## RELATED LINKS`r`n`r`n{{ Fill in the related links here }}`r`n`r`n`r`n"
        )

        ConvertTo-WUDevCommandHelpMarkdown -Text $text -Culture $Culture | Should -BeExactly (
            "# Get-Alpha`n`n## SYNTAX`n`n## DESCRIPTION`n`nText.`n`n### CommonParameters`n`n$commonParameters`n`n## INPUTS`n`n## RELATED LINKS`n"
        )
    }

    It 'defines the fixed text of every help culture' {
        foreach ($culture in $commandHelpCultures.Keys) {
            $helpText = Get-WUDevCommandHelpText -Culture $culture
            foreach ($name in @('CommonParameters', 'Confirm', 'WhatIf', 'ExampleTitle')) {
                [string]$helpText.$name | Should -Not -BeNullOrEmpty -Because "$culture must define $name"
            }
        }
        { Get-WUDevCommandHelpText -Culture 'fr-FR' } | Should -Throw '*not defined for the culture*'
    }

    It 'moves the example code and remarks to their elements and removes links without a URI' {
        $path = Join-Path -Path $script:FixtureDirectory -ChildPath 'help.xml'
        $separator = [char]0x80
        Write-Utf8File -Path $path -Text @"
<?xml version="1.0" encoding="utf-8"?>
<helpItems xmlns:command="http://schemas.microsoft.com/maml/dev/command/2004/10" xmlns:dev="http://schemas.microsoft.com/maml/dev/2004/10" xmlns:maml="http://schemas.microsoft.com/maml/2004/10" schema="maml" xmlns="http://msh">
  <command:command>
    <command:examples>
      <command:example>
        <maml:title>Example 1</maml:title>
        <maml:introduction>
          <maml:para>``````powershell
Get-Alpha -Name 'a'
Get-Alpha -Name 'b'
``````</maml:para>
          <maml:para>$separator</maml:para>
          <maml:para>Gets two items.</maml:para>
          <maml:para>Second paragraph.</maml:para>
        </maml:introduction>
        <dev:code />
        <dev:remarks />
      </command:example>
    </command:examples>
    <command:relatedLinks>
      <maml:navigationLink>
        <maml:linkText>Online Version</maml:linkText>
        <maml:uri />
      </maml:navigationLink>
    </command:relatedLinks>
  </command:command>
  <command:command>
    <command:examples>
      <command:example>
        <maml:title>Example 1</maml:title>
        <maml:introduction>
          <maml:para>``````powershell
Get-Beta
``````</maml:para>
        </maml:introduction>
        <dev:code />
        <dev:remarks />
      </command:example>
    </command:examples>
    <command:relatedLinks>
      <maml:navigationLink>
        <maml:linkText>Online Version</maml:linkText>
        <maml:uri />
      </maml:navigationLink>
      <maml:navigationLink>
        <maml:linkText>Project</maml:linkText>
        <maml:uri>https://example.com/beta</maml:uri>
      </maml:navigationLink>
    </command:relatedLinks>
  </command:command>
</helpItems>
"@

        Repair-WUDevMaml -Path $path

        $document = [xml][System.IO.File]::ReadAllText($path, [System.Text.Encoding]::UTF8)
        # The helpItems element also has an xmlns:command attribute, so read the example by its qualified name.
        $example = $document.GetElementsByTagName('command:example')[0]
        $example.code | Should -BeExactly "Get-Alpha -Name 'a'`nGet-Alpha -Name 'b'"
        @($example.remarks.para) | Should -Be @('Gets two items.', 'Second paragraph.')
        $example.SelectSingleNode("*[local-name()='introduction']").HasChildNodes | Should -BeFalse
        [System.IO.File]::ReadAllBytes($path)[0] | Should -Not -Be 0xEF

        $commands = $document.GetElementsByTagName('command:command')
        $commands[0].SelectSingleNode("*[local-name()='relatedLinks']") | Should -BeNullOrEmpty
        $links = $commands[1].SelectNodes("*[local-name()='relatedLinks']/*[local-name()='navigationLink']")
        @($links | ForEach-Object { $_.linkText }) | Should -Be @('Project')
    }

    It 'rejects an example without exactly one code block' {
        $path = Join-Path -Path $script:FixtureDirectory -ChildPath 'help.xml'
        Write-Utf8File -Path $path -Text @'
<?xml version="1.0" encoding="utf-8"?>
<helpItems xmlns:command="http://schemas.microsoft.com/maml/dev/command/2004/10" xmlns:dev="http://schemas.microsoft.com/maml/dev/2004/10" xmlns:maml="http://schemas.microsoft.com/maml/2004/10" schema="maml" xmlns="http://msh">
  <command:command>
    <command:examples>
      <command:example>
        <maml:title>Example 1</maml:title>
        <maml:introduction>
          <maml:para>Only text.</maml:para>
        </maml:introduction>
        <dev:code />
        <dev:remarks />
      </command:example>
    </command:examples>
  </command:command>
</helpItems>
'@

        { Repair-WUDevMaml -Path $path } | Should -Throw '*exactly one code block*'
    }
}

Describe 'Command help maintenance' {
    BeforeAll {
        Import-WUDevPlatyPS
    }

    BeforeEach {
        $script:FixtureName = 'HelpFixture' + [guid]::NewGuid().ToString('N')
        $script:FixtureDirectory = Join-Path -Path $TestDrive -ChildPath $script:FixtureName
        $script:HelpFixtureDirectory = Join-Path -Path $script:FixtureDirectory -ChildPath 'commands'
        $null = New-Item -Path $script:HelpFixtureDirectory -ItemType Directory -Force
        $script:FixtureModulePath = Join-Path -Path $script:FixtureDirectory -ChildPath "$($script:FixtureName).psm1"
        $script:FixtureManifestPath = Join-Path -Path $script:FixtureDirectory -ChildPath "$($script:FixtureName).psd1"
        Write-Utf8File -Path $script:FixtureModulePath -Text @'
function Get-Alpha {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$Name
    )
}
'@
        New-ModuleManifest -Path $script:FixtureManifestPath -RootModule "$($script:FixtureName).psm1" -ModuleVersion '1.0.0' -FunctionsToExport 'Get-Alpha'
        $script:UpdateParameters = @{
            ManifestPath = $script:FixtureManifestPath
            Directory = $script:HelpFixtureDirectory
        }
        $script:EnglishPath = Join-Path -Path $script:HelpFixtureDirectory -ChildPath 'Get-Alpha.md'
        $script:JapanesePath = Join-Path -Path $script:HelpFixtureDirectory -ChildPath 'Get-Alpha.ja.md'
    }

    AfterEach {
        Get-Module -Name $script:FixtureName -All | Remove-Module -Force
    }

    It 'creates English and Japanese help with placeholders for a new command' {
        { Update-WUDevCommandHelp @script:UpdateParameters -Check } | Should -Throw '*out of date*Get-Alpha.md*'
        Test-Path -LiteralPath $script:EnglishPath | Should -BeFalse

        Update-WUDevCommandHelp @script:UpdateParameters

        $english = [System.IO.File]::ReadAllText($script:EnglishPath, [System.Text.Encoding]::UTF8)
        $japanese = [System.IO.File]::ReadAllText($script:JapanesePath, [System.Text.Encoding]::UTF8)
        $english | Should -Match '(?m)^Locale: en-US$'
        $japanese | Should -Match '(?m)^Locale: ja-JP$'
        $english | Should -Match '\{\{ Fill in the Synopsis \}\}'
        $english | Should -Match '(?m)^### Example 1$'
        $japanese | Should -Match ([regex]::Escape(([string](Get-WUDevCommandHelpText -Culture 'ja-JP').ExampleTitle -f 1)))
        $english | Should -Match "external help file: $($script:FixtureName)-help.xml"
        $english | Should -Not -Match '## ALIASES'
        $english | Should -Not -Match "`r"
        Update-WUDevCommandHelp @script:UpdateParameters -Check
    }

    It 'keeps the written text and refreshes the parameters from the command' {
        Update-WUDevCommandHelp @script:UpdateParameters
        $english = [System.IO.File]::ReadAllText($script:EnglishPath, [System.Text.Encoding]::UTF8)
        $english = $english.Replace('{{ Fill in the Synopsis }}', 'Gets an alpha item.')
        $english = [regex]::Replace($english, '(?s)(### -Name\n\n)\{\{ Fill in the Description \}\}', '${1}Specifies the name.')
        Write-Utf8File -Path $script:EnglishPath -Text $english
        Write-Utf8File -Path $script:FixtureModulePath -Text @'
function Get-Alpha {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$Name,

        [int]$Count
    )
}
'@
        Get-Module -Name $script:FixtureName -All | Remove-Module -Force

        { Update-WUDevCommandHelp @script:UpdateParameters -Check } | Should -Throw '*out of date*'
        [System.IO.File]::ReadAllText($script:EnglishPath, [System.Text.Encoding]::UTF8) | Should -BeExactly $english

        Update-WUDevCommandHelp @script:UpdateParameters

        $updated = [System.IO.File]::ReadAllText($script:EnglishPath, [System.Text.Encoding]::UTF8)
        $updated | Should -Match 'Gets an alpha item\.'
        $updated | Should -Match '(?s)### -Name\n\nSpecifies the name\.'
        $updated | Should -Match '(?s)### -Count\n\n\{\{ Fill in the Description \}\}'
        $updated | Should -Match '\[\[-Count\] <int>\]'
    }

    It 'reports and removes the help of a command that is not exported' {
        Update-WUDevCommandHelp @script:UpdateParameters
        $orphanPath = Join-Path -Path $script:HelpFixtureDirectory -ChildPath 'Get-Removed.md'
        Write-Utf8File -Path $orphanPath -Text (ConvertTo-HelpMarkdown -Synopsis 'Removed.')

        { Update-WUDevCommandHelp @script:UpdateParameters -Check } | Should -Throw '*Get-Removed.md*'
        Test-Path -LiteralPath $orphanPath | Should -BeTrue

        Update-WUDevCommandHelp @script:UpdateParameters

        Test-Path -LiteralPath $orphanPath | Should -BeFalse
    }
}
