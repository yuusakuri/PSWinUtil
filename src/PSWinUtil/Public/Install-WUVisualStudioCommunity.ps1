function Install-WUVisualStudioCommunity {
    [CmdletBinding(SupportsShouldProcess = $true)]
    param(
        [ValidatePattern('^[a-zA-Z0-9][a-zA-Z0-9_.-]*$')]
        [string[]]$Workload,

        [ValidateNotNullOrEmpty()]
        [string]$ConfigurationPath
    )

    if (-not $PSCmdlet.ShouldProcess('VisualStudioCommunity', 'Installs Visual Studio Community with selected workloads')) {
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
    Install-WUWingetPackage -Id 'Microsoft.VisualStudio.2022.Community' -Source 'winget' -Override $commandLine -WhatIf:$false -Confirm:$false -ErrorAction Stop
}
