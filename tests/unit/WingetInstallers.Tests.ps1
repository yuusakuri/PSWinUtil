BeforeDiscovery {
    . (Join-Path -Path $PSScriptRoot -ChildPath '../TestBootstrap.ps1')

    # Every installer that only hands a fixed package ID to Install-WUWingetPackage is found from its source, so a new
    # installer is tested without copying its ID here. The network contract test checks that each ID exists in WinGet.
    $script:Installers = foreach ($command in Get-Command -Module PSWinUtil -Name 'Install-WU*' -CommandType Function) {
        $calls = @($command.ScriptBlock.Ast.FindAll({
                    param($node)
                    $node -is [System.Management.Automation.Language.CommandAst] -and
                    $node.GetCommandName() -eq 'Install-WUWingetPackage'
                }, $true))
        if ($calls.Count -ne 1) { continue }
        # Installers that first check for an existing command have their own tests of that decision.
        $checksExisting = $command.ScriptBlock.Ast.Find({
                param($node)
                $node -is [System.Management.Automation.Language.CommandAst] -and $node.GetCommandName() -eq 'Test-WUCommand'
            }, $true)
        if ($checksExisting) { continue }
        $elements = $calls[0].CommandElements
        $idIndex = -1
        for ($index = 0; $index -lt $elements.Count; $index++) {
            if ($elements[$index] -is [System.Management.Automation.Language.CommandParameterAst] -and $elements[$index].ParameterName -eq 'Id') {
                $idIndex = $index
            }
        }
        if ($idIndex -lt 0) { continue }
        $idArgument = $elements[$idIndex + 1]
        $idParameter = $null
        if ($idArgument -is [System.Management.Automation.Language.VariableExpressionAst]) {
            # Versioned installers take the package ID as a parameter whose default names the current release.
            $idParameter = $idArgument.VariablePath.UserPath
            $default = $command.ScriptBlock.Ast.Body.ParamBlock.Parameters |
                Where-Object { $_.Name.VariablePath.UserPath -eq $idParameter } |
                ForEach-Object { $_.DefaultValue }
            if ($default -isnot [System.Management.Automation.Language.StringConstantExpressionAst]) { continue }
            $packageId = $default.Value
        } elseif ($idArgument -is [System.Management.Automation.Language.StringConstantExpressionAst]) {
            $packageId = $idArgument.Value
        } else {
            continue
        }
        $mandatory = @($command.Parameters.Values | Where-Object {
                $_.Attributes | Where-Object { $_ -is [System.Management.Automation.ParameterAttribute] -and $_.Mandatory }
            })
        if ($mandatory.Count -gt 0) { continue }
        @{
            Installer = $command.Name
            PackageId = $packageId
            IdParameter = $idParameter
            HasVersion = $command.Parameters.ContainsKey('Version')
        }
    }
}

BeforeAll {
    . (Join-Path -Path $PSScriptRoot -ChildPath '../TestBootstrap.ps1')
}

Describe 'WinGet package installers' {
    BeforeEach {
        # A fake package manager that remembers which packages it installed.
        $script:InstalledPackages = [Collections.Generic.List[pscustomobject]]::new()
        Mock Install-WUWingetPackage -ModuleName PSWinUtil {
            if ($PesterBoundParameters['WhatIf'] -or $WhatIfPreference) { return }
            $script:InstalledPackages.Add([pscustomobject]@{ Id = $Id; Version = $PesterBoundParameters['Version'] })
        }
    }

    It 'installs <PackageId> with <Installer>' -ForEach $script:Installers {
        $parameters = @{ Confirm = $false }
        if ($HasVersion) { $parameters.Version = '1.2.3' }

        & $Installer @parameters

        $script:InstalledPackages | Should -HaveCount 1
        $script:InstalledPackages[0].Id | Should -BeExactly $PackageId
        if ($HasVersion) { $script:InstalledPackages[0].Version | Should -BeExactly '1.2.3' }
    }

    It 'installs another release of the package with <Installer> -<IdParameter>' -ForEach @($script:Installers | Where-Object { $_.IdParameter }) {
        $override = @{ $IdParameter = 'Example.Package.Next' }

        & $Installer -Confirm:$false @override

        $script:InstalledPackages.Id | Should -BeExactly 'Example.Package.Next'
    }

    It 'installs nothing when <Installer> runs with WhatIf' -ForEach $script:Installers {
        & $Installer -WhatIf

        $script:InstalledPackages | Should -HaveCount 0
    }
}
