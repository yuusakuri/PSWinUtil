using namespace System.Management.Automation.Language

function Get-WinGetParameterDefault {
    param([VariableExpressionAst]$Variable, [ScriptBlockAst]$Definition)

    $parameter = $Definition.Find({
            param($node)
            $node -is [ParameterAst] -and $node.Name.VariablePath.UserPath -eq $Variable.VariablePath.UserPath
        }, $true)
    if ($parameter.DefaultValue -isnot [ConstantExpressionAst]) {
        throw "WinGet package variable $($Variable.Extent.Text) has no constant default in $($Definition.Extent.File)."
    }

    $parameter.DefaultValue.Value
}

function Get-WinGetDefaultPackageId {
    param([ExpressionAst]$Expression, [ScriptBlockAst]$Definition)

    if ($Expression -is [StringConstantExpressionAst]) {
        return $Expression.Value
    }
    if ($Expression -is [VariableExpressionAst]) {
        return [string](Get-WinGetParameterDefault -Variable $Expression -Definition $Definition)
    }
    if ($Expression -is [ExpandableStringExpressionAst]) {
        $packageId = $Expression.Value
        $references = $Expression.NestedExpressions | Sort-Object { $_.Extent.Text.Length } -Descending
        foreach ($reference in $references) {
            $value = Get-WinGetParameterDefault -Variable $reference -Definition $Definition
            $packageId = $packageId.Replace($reference.Extent.Text, [string]$value)
        }
        return $packageId
    }

    throw "Cannot determine the default WinGet package ID in $($Definition.Extent.File)."
}

$repositoryRoot = Split-Path -Path (Split-Path -Path $PSScriptRoot -Parent) -Parent
$publicCommands = Join-Path -Path $repositoryRoot -ChildPath 'src/PSWinUtil/Public'
$packageIds = foreach ($file in Get-ChildItem -LiteralPath $publicCommands -Filter 'Install-WU*.ps1' -File) {
    $definition = [Parser]::ParseFile($file.FullName, [ref]$null, [ref]$null)
    $calls = $definition.FindAll({
            param($node)
            $node -is [CommandAst] -and $node.GetCommandName() -eq 'Install-WUWingetPackage'
        }, $true)
    foreach ($call in $calls) {
        $elements = $call.CommandElements
        # MicrosoftStorePackages.NetworkIntegration.Tests.ps1 checks the Microsoft Store products.
        if ($call.Extent.Text -like "*-Source 'msstore'*") {
            continue
        }
        for ($index = 1; $index -lt $elements.Count - 1; $index++) {
            $element = $elements[$index]
            if ($element -isnot [CommandParameterAst] -or $element.ParameterName -ne 'Id') {
                continue
            }

            Get-WinGetDefaultPackageId -Expression $elements[$index + 1] -Definition $definition
            break
        }
    }
}
$packageCases = @($packageIds | Sort-Object -Unique | ForEach-Object { @{ PackageId = $_ } })

if ($packageCases.Count -eq 0) {
    throw 'No WinGet packages were discovered.'
}

BeforeAll {
    . (Join-Path -Path $PSScriptRoot -ChildPath '../TestBootstrap.ps1')
}

Describe 'WinGet community catalog' -Tag Network, Online {
    It 'publishes an exact match for <PackageId>' -ForEach $packageCases {
        $arguments = @('show', '--id', $PackageId, '--exact', '--source', 'winget',
            '--accept-source-agreements', '--disable-interactivity')
        $result = Invoke-WUNativeCommand -Command 'winget.exe' -ArgumentList $arguments -CaptureOutput -ErrorAction Stop

        $result.Succeeded | Should -BeTrue
        $result.StandardOutput | Should -Match ([regex]::Escape("[$PackageId]"))
    }
}
