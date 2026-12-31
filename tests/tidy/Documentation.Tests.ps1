BeforeDiscovery {
    $repositoryRoot = Split-Path -Path (Split-Path -Path $PSScriptRoot -Parent) -Parent

    # The command reference is generated from the English command help, so it has no Japanese version.
    $script:EnglishOnlyDocuments = @('docs/reference/commands.md')

    $markdownFiles = @(Get-ChildItem -LiteralPath $repositoryRoot -Filter 'README*.md' -File)
    $markdownFiles += @(Get-ChildItem -LiteralPath (Join-Path -Path $repositoryRoot -ChildPath 'docs') -Filter '*.md' -File -Recurse)

    $script:Documents = foreach ($file in $markdownFiles) {
        @{
            Path = $file.FullName.Substring($repositoryRoot.Length + 1).Replace('\', '/')
            FullName = $file.FullName
        }
    }
    $script:EnglishDocuments = @(
        $script:Documents |
            Where-Object { $_.Path -notlike '*.ja.md' -and $_.Path -notin $script:EnglishOnlyDocuments }
    )
    $script:JapaneseDocuments = @($script:Documents | Where-Object { $_.Path -like '*.ja.md' })
}

BeforeAll {
    # Windows PowerShell 5.1 reads script files without a BOM as the ANSI code page, so build the label from code points.
    $script:JapaneseLabel = -join [char[]]@(0x65E5, 0x672C, 0x8A9E)

    function Get-DocumentLine {
        param(
            [Parameter(Mandatory)]
            [string]$Path
        )

        # Read as UTF-8 explicitly: Windows PowerShell 5.1 reads files without a BOM as the ANSI code page.
        $text = [System.IO.File]::ReadAllText($Path, [System.Text.UTF8Encoding]::new($false))

        return $text -split "`r?`n"
    }

    function Get-LanguageLine {
        param(
            [Parameter(Mandatory)]
            [string]$Path
        )

        # The language line is the first non-empty line after the title.
        $lines = @(Get-DocumentLine -Path $Path | Where-Object { $_.Trim() -ne '' })
        if ($lines.Count -lt 2) {
            return $null
        }

        return $lines[1]
    }
}

Describe 'English document <Path>' -ForEach $script:EnglishDocuments {
    It 'has a Japanese version' {
        $japaneseName = [System.IO.Path]::GetFileNameWithoutExtension($FullName) + '.ja.md'
        $japanesePath = Join-Path -Path (Split-Path -Path $FullName -Parent) -ChildPath $japaneseName

        Test-Path -LiteralPath $japanesePath -PathType Leaf | Should -BeTrue
    }

    It 'links to the Japanese version in its language line' {
        $japaneseName = [System.IO.Path]::GetFileNameWithoutExtension($FullName) + '.ja.md'

        Get-LanguageLine -Path $FullName | Should -BeExactly "English | [$script:JapaneseLabel]($japaneseName)"
    }
}

Describe 'Japanese document <Path>' -ForEach $script:JapaneseDocuments {
    It 'has an English version' {
        $fileName = Split-Path -Path $FullName -Leaf
        $englishName = $fileName.Substring(0, $fileName.Length - '.ja.md'.Length) + '.md'
        $englishPath = Join-Path -Path (Split-Path -Path $FullName -Parent) -ChildPath $englishName

        Test-Path -LiteralPath $englishPath -PathType Leaf | Should -BeTrue
    }

    It 'links to the English version in its language line' {
        $fileName = Split-Path -Path $FullName -Leaf
        $englishName = $fileName.Substring(0, $fileName.Length - '.ja.md'.Length) + '.md'

        Get-LanguageLine -Path $FullName | Should -BeExactly "[English]($englishName) | $script:JapaneseLabel"
    }
}

Describe 'Relative links in <Path>' -ForEach $script:Documents {
    It 'point to existing files' {
        $directory = Split-Path -Path $FullName -Parent
        $missingTargets = [System.Collections.Generic.List[string]]::new()
        $inCodeBlock = $false

        foreach ($line in (Get-DocumentLine -Path $FullName)) {
            if ($line -match '^\s*```') {
                $inCodeBlock = -not $inCodeBlock
                continue
            }
            if ($inCodeBlock) {
                continue
            }

            foreach ($match in [regex]::Matches($line, '\]\(([^)\s]+)\)')) {
                $target = $match.Groups[1].Value
                if ($target -match '^[a-z][a-z0-9+.-]*:' -or $target.StartsWith('#')) {
                    continue
                }

                $targetPath = $target.Split('#')[0]
                if (-not (Test-Path -LiteralPath (Join-Path -Path $directory -ChildPath $targetPath))) {
                    $missingTargets.Add($target)
                }
            }
        }

        $missingTargets | Should -BeNullOrEmpty
    }
}
