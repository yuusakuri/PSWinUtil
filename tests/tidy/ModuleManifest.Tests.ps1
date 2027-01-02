BeforeAll {
    $repositoryRoot = Split-Path -Path (Split-Path -Path $PSScriptRoot -Parent) -Parent
    $script:ManifestPath = Join-Path -Path $repositoryRoot -ChildPath 'output/PSWinUtil/PSWinUtil.psd1'
    $script:Manifest = Import-PowerShellDataFile -Path $script:ManifestPath
    Import-Module -Name $script:ManifestPath -Force -ErrorAction Stop
    $script:Module = Get-Module -Name 'PSWinUtil' -ErrorAction Stop
}

Describe 'Built module manifest' {
    It 'is valid' {
        { Test-ModuleManifest -Path $script:ManifestPath -ErrorAction Stop } | Should -Not -Throw
    }

    It 'preserves the source release version' {
        $sourceManifestPath = Join-Path -Path $repositoryRoot -ChildPath 'src/PSWinUtil/PSWinUtil.psd1'
        $sourceManifest = Import-PowerShellDataFile -LiteralPath $sourceManifestPath

        Get-ReleaseManifestVersion -Manifest $script:Manifest |
            Should -Be (Get-ReleaseManifestVersion -Manifest $sourceManifest)
    }

    It 'targets Windows PowerShell 5.1 Desktop' {
        $script:Manifest.PowerShellVersion | Should -Be '5.1'
        $script:Manifest.CompatiblePSEditions | Should -Contain 'Desktop'
    }

    It 'has no runtime module dependency' {
        @($script:Manifest.RequiredModules).Count | Should -Be 0
    }

    It 'places content command overrides only in Windows PowerShell' {
        $exportedCommands = @($script:Module.ExportedFunctions.Keys)

        foreach ($commandName in @(
                'Get-Content'
                'Set-Content'
                'Add-Content'
                'Out-File'
            )) {
            $exportedCommands | Should -Not -Contain $commandName
            $command = Get-Command -Name $commandName -ErrorAction Stop

            if ($PSVersionTable.PSEdition -eq 'Desktop') {
                $command.CommandType | Should -Be 'Function'
                $command.ModuleName | Should -Be 'PSWinUtil'
            } else {
                $command.CommandType | Should -Be 'Cmdlet'
                $command.ModuleName | Should -Not -Be 'PSWinUtil'
            }
        }
    }

    It 'exports command override controls only in Windows PowerShell' {
        $exportedCommands = @($script:Module.ExportedFunctions.Keys)

        foreach ($commandName in @('Enable-WUCommandOverride', 'Disable-WUCommandOverride')) {
            if ($PSVersionTable.PSEdition -eq 'Desktop') {
                $exportedCommands | Should -Contain $commandName
            } else {
                $exportedCommands | Should -Not -Contain $commandName
            }
        }
    }

    It 'keeps Invoke-WebRequest as a PowerShell command' {
        $script:Module.ExportedFunctions.Keys | Should -Not -Contain 'Invoke-WebRequest'
        (Get-Command -Name 'Invoke-WebRequest' -ErrorAction Stop).ModuleName |
            Should -Not -Be 'PSWinUtil'
    }

    It 'accepts multiple Scope values in every scoped public command' {
        $scopedCommands = @(
            $script:Module.ExportedFunctions.Values |
                Where-Object { $_.Parameters.ContainsKey('Scope') -and $_.Name -notin 'Compare-WUPath', 'Install-WUWingetPackage' }
        )

        foreach ($command in $scopedCommands) {
            $command.Parameters.Scope.ParameterType |
                Should -Be ([string[]]) -Because "$($command.Name) must accept multiple scopes"
        }

        $script:Module.ExportedFunctions['Compare-WUPath'].Parameters.Scope.ParameterType |
            Should -Be ([string]) -Because 'a path comparison returns one Boolean for one scope'
        $script:Module.ExportedFunctions['Install-WUWingetPackage'].Parameters.Scope.ParameterType |
            Should -Be ([string]) -Because 'WinGet installs a package in one scope'
    }

    It 'supports WhatIf in every public command whose verb changes state' {
        # Commands with these verbs change the system, so each one must be previewable with WhatIf.
        $stateChangingVerbs = @(
            'Add', 'Clear', 'Copy', 'Disable', 'Enable', 'Export', 'Import', 'Install', 'Register', 'Remove', 'Repair',
            'Restart', 'Set', 'Start', 'Stop', 'Unregister', 'Update'
        )
        $commandsWithoutWhatIf = @(
            $script:Module.ExportedFunctions.Values |
                Where-Object { $_.Verb -in $stateChangingVerbs -and -not $_.Parameters.ContainsKey('WhatIf') } |
                ForEach-Object { $_.Name }
        )

        $commandsWithoutWhatIf | Should -BeNullOrEmpty
    }

    It 'uses consistent wildcard and literal parameters for file selectors' {
        $fileSelectorCommands = @(
            $script:Module.ExportedFunctions.Values |
                Where-Object {
                    $_.Parameters.ContainsKey('Path') -and
                    $_.Parameters.Path.Attributes.TypeId -contains
                    [System.Management.Automation.SupportsWildcardsAttribute]
                }
        )

        foreach ($command in $fileSelectorCommands) {
            $command.Parameters.Keys | Should -Contain 'Path'
            $command.Parameters.Keys | Should -Contain 'LiteralPath'
            $command.Parameters.Path.ParameterType |
                Should -Be $command.Parameters.LiteralPath.ParameterType
            $wildcardAttributes = @(
                $command.Parameters.Path.Attributes |
                    Where-Object {
                        $_ -is [System.Management.Automation.SupportsWildcardsAttribute]
                    }
            )
            $wildcardAttributes | Should -HaveCount 1
            $command.Parameters.LiteralPath.Aliases | Should -Contain 'PSPath'
            $command.Parameters.LiteralPath.Aliases | Should -Contain 'LP'
        }
    }
}
