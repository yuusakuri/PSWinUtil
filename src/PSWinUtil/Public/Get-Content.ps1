function Get-Content {
    [Diagnostics.CodeAnalysis.SuppressMessageAttribute(
        'PSAvoidOverwritingBuiltInCmdlets',
        '',
        Justification = 'The public proxy intentionally changes the Windows PowerShell default file encoding.'
    )]
    [CmdletBinding(DefaultParameterSetName = 'Path', SupportsTransactions = $true)]
    param(
        [Parameter(ValueFromPipelineByPropertyName = $true)]
        [long]$ReadCount,

        [Parameter(ValueFromPipelineByPropertyName = $true)]
        [Alias('First', 'Head')]
        [ValidateRange(0, [long]::MaxValue)]
        [long]$TotalCount,

        [Parameter(ValueFromPipelineByPropertyName = $true)]
        [Alias('Last')]
        [ValidateRange(0, [int]::MaxValue)]
        [int]$Tail,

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
        Get-WUFileCommandDynamicParameter -CommandName 'Get-Content' -BoundParameter $PSBoundParameters
    }

    begin {
        $outBuffer = $null
        if ($PSBoundParameters.TryGetValue('OutBuffer', [ref]$outBuffer)) {
            $PSBoundParameters.OutBuffer = 1
        }
        if (
            $MyInvocation.MyCommand.Parameters.ContainsKey('Encoding') -and
            -not $PSBoundParameters.ContainsKey('Encoding')
        ) {
            $PSBoundParameters.Encoding = 'UTF8'
        }

        $wrappedCommand = $ExecutionContext.InvokeCommand.GetCommand(
            'Microsoft.PowerShell.Management\Get-Content',
            [System.Management.Automation.CommandTypes]::Cmdlet
        )
        $commandScript = { & $wrappedCommand @PSBoundParameters }
        $steppablePipeline = $commandScript.GetSteppablePipeline($MyInvocation.CommandOrigin)
        $steppablePipeline.Begin($PSCmdlet)
    }

    process {
        try {
            $steppablePipeline.Process($_)
        } catch {
            $steppablePipeline.Dispose()
            throw
        }
    }

    end {
        try {
            $steppablePipeline.End()
        } finally {
            $steppablePipeline.Dispose()
        }
    }
}
