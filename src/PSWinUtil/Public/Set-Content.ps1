function Set-Content {
    [Diagnostics.CodeAnalysis.SuppressMessageAttribute(
        'PSAvoidOverwritingBuiltInCmdlets',
        '',
        Justification = 'The public proxy intentionally changes the Windows PowerShell default file format.'
    )]
    [Diagnostics.CodeAnalysis.SuppressMessageAttribute(
        'PSShouldProcess',
        '',
        Justification = 'The proxy approves the operation once and suppresses delegated confirmation.'
    )]
    [CmdletBinding(
        DefaultParameterSetName = 'Path',
        SupportsShouldProcess = $true,
        ConfirmImpact = 'Medium',
        SupportsTransactions = $true
    )]
    param(
        [Parameter(
            Mandatory = $true,
            Position = 1,
            ValueFromPipeline = $true,
            ValueFromPipelineByPropertyName = $true
        )]
        [AllowNull()]
        [AllowEmptyCollection()]
        [object[]]$Value,

        [Parameter()]
        [switch]$PassThru,

        [Parameter(
            ParameterSetName = 'Path',
            Mandatory = $true,
            Position = 0,
            ValueFromPipelineByPropertyName = $true
        )]
        [SupportsWildcards()]
        [string[]]$Path,

        [Parameter(
            ParameterSetName = 'LiteralPath',
            Mandatory = $true,
            ValueFromPipelineByPropertyName = $true
        )]
        [Alias('PSPath', 'LP')]
        [string[]]$LiteralPath,

        [Parameter()]
        [string]$Filter,

        [Parameter()]
        [string[]]$Include,

        [Parameter()]
        [string[]]$Exclude,

        [Parameter()]
        [switch]$Force,

        [Parameter(ValueFromPipelineByPropertyName = $true)]
        [System.Management.Automation.CredentialAttribute()]
        [pscredential]$Credential
    )

    dynamicparam {
        Get-WUFileCommandDynamicParameter -CommandName 'Set-Content' -BoundParameter $PSBoundParameters
    }

    begin {
        $paths = @()
        if ($null -ne $Path) {
            $paths += $Path
        }
        if ($null -ne $LiteralPath) {
            $paths += $LiteralPath
        }
        $targetDescription = $paths -join ', '
        $approved = $PSCmdlet.ShouldProcess($targetDescription, 'Set file content')
        if (-not $approved) {
            return
        }

        $outBuffer = $null
        if ($PSBoundParameters.TryGetValue('OutBuffer', [ref]$outBuffer)) {
            $PSBoundParameters.OutBuffer = 1
        }
        $hasEncodingParameter = $MyInvocation.MyCommand.Parameters.ContainsKey('Encoding')
        if ($hasEncodingParameter -and -not $PSBoundParameters.ContainsKey('Encoding')) {
            $PSBoundParameters.Encoding = 'UTF8'
        }
        $normalizeOutput = $hasEncodingParameter -and
        $PSBoundParameters.Encoding.ToString() -ieq 'UTF8' -and
        -not $PSBoundParameters.ContainsKey('Stream')

        $PSBoundParameters.Remove('WhatIf') | Out-Null
        $wrappedCommand = $ExecutionContext.InvokeCommand.GetCommand(
            'Microsoft.PowerShell.Management\Set-Content',
            [System.Management.Automation.CommandTypes]::Cmdlet
        )
        $commandScript = { & $wrappedCommand @PSBoundParameters }
        $steppablePipeline = $commandScript.GetSteppablePipeline($MyInvocation.CommandOrigin)
        $steppablePipeline.Begin($PSCmdlet)
    }

    process {
        if ($approved) {
            try {
                $steppablePipeline.Process($_)
            } catch {
                $steppablePipeline.Dispose()
                throw
            }
        }
    }

    end {
        if (-not $approved) {
            return
        }
        try {
            $steppablePipeline.End()
        } finally {
            $steppablePipeline.Dispose()
        }
        if ($normalizeOutput) {
            foreach ($filePath in @(Get-WUContentFilePath -BoundParameter $PSBoundParameters)) {
                Convert-WUTextFileToUtf8Lf -Path $filePath
            }
        }
    }
}
