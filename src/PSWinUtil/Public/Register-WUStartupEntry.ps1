function Register-WUStartupEntry {
    [Diagnostics.CodeAnalysis.SuppressMessageAttribute(
        'PSShouldProcess',
        '',
        Justification = 'Set-WURegistryProperty evaluates ShouldProcess for the delegated change.'
    )]
    [CmdletBinding(SupportsShouldProcess = $true)]
    [OutputType('PSWinUtil.StartupEntry')]
    param(
        [Parameter(Mandatory = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$Name,

        [Parameter(Mandatory = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$FilePath,

        [Parameter()]
        [AllowEmptyString()]
        [string[]]$ArgumentList = @(),

        [Parameter()]
        [ValidateSet('User', 'Machine')]
        [string[]]$Scope = 'User',

        [Parameter()]
        [switch]$PassThru
    )

    $fullPath = ConvertTo-WUFullPath -Path $FilePath
    Assert-WUPathProperty -LiteralPath $fullPath -Leaf
    $commandLineParts = @(
        ConvertTo-WUCommandLineArgument -Argument $fullPath -AlwaysQuote
    )
    foreach ($argument in $ArgumentList) {
        $commandLineParts += ConvertTo-WUCommandLineArgument -Argument $argument
    }
    $commandLine = $commandLineParts -join ' '
    if ($commandLine.Length -gt 260) {
        throw 'A startup command line cannot be longer than 260 characters.'
    }

    $shouldProcessParameters = Select-WUBoundParameter -BoundParameters $PSBoundParameters -Name 'WhatIf', 'Confirm'

    $scopes = @($Scope | Select-Object -Unique)
    foreach ($targetScope in $scopes) {
        $registryPath = switch ($targetScope) {
            'User' { 'Registry::HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Run' }
            'Machine' { 'Registry::HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Run' }
        }
        $setParameters = @{
            Path = $registryPath
            Name = $Name
            Value = $commandLine
            Type = 'String'
        }
        Set-WURegistryProperty @setParameters @shouldProcessParameters
    }

    if ($PassThru) {
        Get-WUStartupEntry -Name $Name -Scope $scopes
    }
}
