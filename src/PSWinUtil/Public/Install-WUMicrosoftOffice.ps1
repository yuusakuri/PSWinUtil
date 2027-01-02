function Install-WUMicrosoftOffice {
    [CmdletBinding(DefaultParameterSetName = 'Default', SupportsShouldProcess = $true)]
    param(
        [Parameter(Mandatory = $true, ParameterSetName = 'Configuration', Position = 0)]
        [ValidateNotNullOrEmpty()]
        [string]$ConfigurationPath,

        [Parameter(ParameterSetName = 'Configuration', Position = 1)]
        [ValidateNotNullOrEmpty()]
        [string]$SetupPath
    )

    if ($PSCmdlet.ParameterSetName -eq 'Default') {
        $shouldProcessParameters = Select-WUBoundParameter -BoundParameters $PSBoundParameters -Name 'WhatIf', 'Confirm'
        Install-WUWingetPackage -Id 'Microsoft.Office' @shouldProcessParameters
        return
    }

    if (-not $PSCmdlet.ShouldProcess($ConfigurationPath, 'Installs Office with a supplied Office Deployment Tool configuration')) {
        return
    }

    $configuration = Get-Item -LiteralPath $ConfigurationPath -ErrorAction Stop
    if ($configuration.PSIsContainer -or $configuration.Extension -ne '.xml') {
        throw 'Specify an Office Deployment Tool XML configuration file.'
    }
    if (-not $SetupPath) {
        Install-WUWingetPackage -Id 'Microsoft.OfficeDeploymentTool' -WhatIf:$false -Confirm:$false -ErrorAction Stop
        $SetupPath = @($env:ProgramFiles, $env:ProgramW6432, [Environment]::GetEnvironmentVariable('ProgramFiles(x86)')) |
            Where-Object { $_ } | Select-Object -Unique | ForEach-Object {
                Join-Path -Path $_ -ChildPath 'OfficeDeploymentTool\setup.exe'
            } | Where-Object { Test-Path -LiteralPath $_ -PathType Leaf } | Select-Object -First 1
        if (-not $SetupPath) {
            throw 'Office Deployment Tool setup.exe could not be found.'
        }
    }
    $setup = Get-Item -LiteralPath $SetupPath -ErrorAction Stop
    [void](Invoke-WUNativeCommand -Command $setup.FullName -ArgumentList @('/configure', $configuration.FullName) -WhatIf:$false -Confirm:$false -ErrorAction Stop)
}
