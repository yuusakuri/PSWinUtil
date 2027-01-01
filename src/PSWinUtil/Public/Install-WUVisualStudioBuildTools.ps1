function Install-WUVisualStudioBuildTools {
    [Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSUseSingularNouns', '', Justification = 'Visual Studio Build Tools is the product name.')]
    [CmdletBinding(SupportsShouldProcess = $true)]
    param(
        [ValidatePattern('^[a-zA-Z0-9][a-zA-Z0-9_.-]*$')]
        [string[]]$Workload,

        [ValidateNotNullOrEmpty()]
        [string]$ConfigurationPath
    )

    if (-not $PSCmdlet.ShouldProcess('VisualStudioBuildTools', 'Installs Visual Studio Build Tools with selected workloads')) {
        return
    }

    $override = @('--wait', '--passive', '--norestart')
    foreach ($item in $Workload) {
        $override += @('--add', $item)
    }
    if ($ConfigurationPath) {
        $file = Get-Item -LiteralPath $ConfigurationPath -ErrorAction Stop
        if ($file.PSIsContainer -or $file.Extension -ne '.vsconfig') {
            throw 'Specify a Visual Studio .vsconfig file.'
        }
        $override += @('--config', $file.FullName)
    }
    $commandLine = ($override | ForEach-Object { ConvertTo-WUCommandLineArgument -Argument $_ }) -join ' '
    $arguments = @('install', '--id', 'Microsoft.VisualStudio.2022.BuildTools', '--exact', '--source', 'winget', '--accept-source-agreements', '--accept-package-agreements', '--override', $commandLine)
    [void](Invoke-WUNativeCommand -Command 'winget.exe' -ArgumentList $arguments -WhatIf:$false -Confirm:$false -ErrorAction Stop)
}
