BeforeAll {
    $repositoryRoot = Split-Path -Path (Split-Path -Path $PSScriptRoot -Parent) -Parent
    . (Join-Path -Path $repositoryRoot -ChildPath 'dev.ps1')
}

Describe 'Built command reference' {
    It 'matches the exported commands and their help' {
        $manifestPath = Join-Path -Path $repositoryRoot -ChildPath 'output/PSWinUtil/PSWinUtil.psd1'
        $referencePath = Join-Path -Path $repositoryRoot -ChildPath 'docs/reference/commands.md'

        Update-CommandReference -ManifestPath $manifestPath -Path $referencePath -Check
    }
}
