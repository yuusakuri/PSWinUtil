function Install-WUMicrosoftOffice {
    <#
    .SYNOPSIS
    Installs Office with a supplied Office Deployment Tool configuration.

    .DESCRIPTION
    Installs Office with a supplied Office Deployment Tool configuration.

    .PARAMETER ConfigurationPath
    Specifies an installer configuration file.

    .PARAMETER SetupPath
    Specifies an existing Office Deployment Tool setup.exe.

    .EXAMPLE
    Install-WUMicrosoftOffice -ConfigurationPath '.\office.xml'

    Installs Office with a supplied Office Deployment Tool configuration.
    #>
    [CmdletBinding(SupportsShouldProcess = $true)]
    param(
        [Parameter(Mandatory = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$ConfigurationPath,

        [ValidateNotNullOrEmpty()]
        [string]$SetupPath
    )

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
