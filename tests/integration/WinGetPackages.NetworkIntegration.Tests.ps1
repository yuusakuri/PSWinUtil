using namespace System.Management.Automation.Language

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
        for ($index = 1; $index -lt $elements.Count - 1; $index++) {
            $element = $elements[$index]
            if ($element -isnot [CommandParameterAst] -or $element.ParameterName -ne 'Id') {
                continue
            }

            $id = $elements[$index + 1]
            if ($id -is [VariableExpressionAst]) {
                $parameter = $definition.Find({
                        param($node)
                        $node -is [ParameterAst] -and $node.Name.VariablePath.UserPath -eq $id.VariablePath.UserPath
                    }, $true)
                $id = $parameter.DefaultValue
            }
            if ($id -isnot [StringConstantExpressionAst]) {
                throw "Cannot determine the default WinGet package ID in $($file.Name)."
            }
            $id.Value
            break
        }
    }
}
$packageCases = @($packageIds | Sort-Object -Unique | ForEach-Object { @{ PackageId = $_ } })

if ($packageCases.Count -eq 0) {
    throw 'No WinGet packages were discovered.'
}

BeforeAll {
    . (Join-Path -Path $PSScriptRoot -ChildPath '../UnitTestBootstrap.ps1')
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
