BeforeAll {
    $repositoryRoot = Split-Path -Path (Split-Path -Path $PSScriptRoot -Parent) -Parent
    . (Join-Path -Path $repositoryRoot -ChildPath 'dev.ps1')
    $script:ManifestPath = Join-Path -Path $repositoryRoot -ChildPath 'output/PSWinUtil/PSWinUtil.psd1'
    Import-Module -Name $script:ManifestPath -Force -ErrorAction Stop

    # Get-Help is slow in Windows PowerShell 5.1, so both checks share the help read here.
    $script:Help = [ordered]@{}
    foreach ($functionName in (Get-Module -Name 'PSWinUtil' -ErrorAction Stop).ExportedFunctions.Keys) {
        $script:Help[$functionName] = Get-Help -Name "PSWinUtil\$functionName" -Full
    }
}

Describe 'Built command reference' {
    It 'matches the exported commands and their help' {
        $referencePath = Join-Path -Path $repositoryRoot -ChildPath 'docs/reference/commands.md'

        Update-CommandReference -ManifestPath $script:ManifestPath -Path $referencePath -Check -HelpCache $script:Help
    }
}

Describe 'Public command help' {
    It 'is complete for every exported function' {
        $commonParameterNames = @(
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
        foreach ($functionName in $script:Help.Keys) {
            $help = $script:Help[$functionName]

            $help.Synopsis | Should -Not -BeNullOrEmpty
            @($help.Description).Count | Should -BeGreaterThan 0
            $examplesProperty = @(
                $help.PSObject.Properties |
                    Where-Object { $_.Name -ieq 'Examples' }
            )
            if ($examplesProperty.Count -ne 1) {
                throw "Public command help does not contain Examples: $functionName"
            }
            $exampleProperty = @(
                ($examplesProperty | Select-Object -First 1).Value.PSObject.Properties |
                    Where-Object { $_.Name -ieq 'Example' }
            )
            $exampleCount = 0
            if ($exampleProperty.Count -eq 1) {
                $exampleCount = @(($exampleProperty | Select-Object -First 1).Value).Count
            }
            $exampleCount | Should -BeGreaterThan 0

            $command = Get-Command -Name $functionName -Module 'PSWinUtil'
            foreach ($parameterName in $command.Parameters.Keys) {
                if ($command.Parameters[$parameterName].IsDynamic) {
                    continue
                }
                if ($parameterName -in $commonParameterNames) {
                    continue
                }

                $parameterHelp = @(
                    $help.Parameters.Parameter |
                        Where-Object { $_.Name -eq $parameterName }
                )
                $parameterHelp.Count | Should -Be 1 -Because "$functionName must document $parameterName"
                ($parameterHelp | Select-Object -First 1).Description | Should -Not -BeNullOrEmpty
            }
        }
    }
}
