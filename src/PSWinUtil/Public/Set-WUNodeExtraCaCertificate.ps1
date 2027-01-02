function Set-WUNodeExtraCaCertificate {
    [Diagnostics.CodeAnalysis.SuppressMessageAttribute(
        'PSShouldProcess',
        '',
        Justification = 'Set-WUEnvironmentVariable evaluates ShouldProcess for the delegated change.'
    )]
    [CmdletBinding(
        DefaultParameterSetName = 'Path',
        SupportsShouldProcess = $true
    )]
    param(
        [Parameter(
            Mandatory = $true,
            ParameterSetName = 'Path',
            Position = 0
        )]
        [ValidateNotNullOrEmpty()]
        [SupportsWildcards()]
        [string]$Path,

        [Parameter(
            Mandatory = $true,
            ParameterSetName = 'LiteralPath'
        )]
        [Alias('PSPath', 'LP')]
        [ValidateNotNullOrEmpty()]
        [string]$LiteralPath,

        [Parameter()]
        [ValidateSet('Process', 'User', 'Machine')]
        [string[]]$Scope = 'User'
    )

    $resolveParameters = @{
        ParameterSetName = $PSCmdlet.ParameterSetName
        Path = $Path
        LiteralPath = $LiteralPath
        DenyMultiplePaths = $true
    }
    $fullCertificatePath = Resolve-WUPathFromParameterSet @resolveParameters |
        ConvertTo-WUFullPath
    Assert-WUPathProperty -LiteralPath $fullCertificatePath -Leaf

    $shouldProcessParameters = Select-WUBoundParameter -BoundParameters $PSBoundParameters -Name 'WhatIf', 'Confirm'

    Set-WUEnvironmentVariable -Name 'NODE_EXTRA_CA_CERTS' -Value $fullCertificatePath -Scope $Scope @shouldProcessParameters
}
