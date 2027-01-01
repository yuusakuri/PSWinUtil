function Add-Content {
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
        Get-WUFileCommandDynamicParameter -CommandName 'Add-Content' -BoundParameter $PSBoundParameters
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
        $approved = $PSCmdlet.ShouldProcess($targetDescription, 'Add file content')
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
        $readOnlyPaths = @{}
        $preparedFilePaths = @{}
        $hasExplicitPath = $PSBoundParameters.ContainsKey('Path') -or $PSBoundParameters.ContainsKey('LiteralPath')
        $hasCollectedExplicitPaths = $false
        $pathsToNormalize = [System.Collections.Generic.HashSet[string]]::new([System.StringComparer]::OrdinalIgnoreCase)

        if ($normalizeOutput) {
            try {
                Initialize-WUContentFileForAppend -BoundParameter $PSBoundParameters -ReadOnlyPaths $readOnlyPaths -PreparedFilePaths $preparedFilePaths
            } catch {
                Restore-WUContentFileAttribute -ReadOnlyPaths $readOnlyPaths
                throw
            }
        }

        $steppablePipeline = $null
        try {
            $PSBoundParameters.Remove('WhatIf') | Out-Null
            $wrappedCommand = $ExecutionContext.InvokeCommand.GetCommand(
                'Microsoft.PowerShell.Management\Add-Content',
                [System.Management.Automation.CommandTypes]::Cmdlet
            )
            $commandScript = { & $wrappedCommand @PSBoundParameters }
            $steppablePipeline = $commandScript.GetSteppablePipeline($MyInvocation.CommandOrigin)
            $steppablePipeline.Begin($PSCmdlet)
        } catch {
            try {
                if ($null -ne $steppablePipeline) {
                    $steppablePipeline.Dispose()
                }
            } finally {
                Restore-WUContentFileAttribute -ReadOnlyPaths $readOnlyPaths
            }
            throw
        }
    }

    process {
        if ($approved) {
            try {
                if ($normalizeOutput -and -not $hasExplicitPath) {
                    Initialize-WUContentFileForAppend -BoundParameter $PSBoundParameters -ReadOnlyPaths $readOnlyPaths -PreparedFilePaths $preparedFilePaths
                }
                if ($normalizeOutput -and (-not $hasExplicitPath -or -not $hasCollectedExplicitPaths)) {
                    $normalizationParameters = @{} + $PSBoundParameters
                    $normalizationParameters.Remove('Path') | Out-Null
                    $normalizationParameters.LiteralPath = [string[]]@(Get-WUContentFilePath -BoundParameter $PSBoundParameters -AllowNonExisting)
                }
                $steppablePipeline.Process($_)
                if ($normalizeOutput -and (-not $hasExplicitPath -or -not $hasCollectedExplicitPaths)) {
                    $pathsToNormalize.UnionWith([string[]]@(Get-WUContentFilePath -BoundParameter $normalizationParameters))
                    $hasCollectedExplicitPaths = $true
                }
            } catch {
                try {
                    $steppablePipeline.Dispose()
                } finally {
                    Restore-WUContentFileAttribute -ReadOnlyPaths $readOnlyPaths
                }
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
            if ($normalizeOutput) {
                foreach ($filePath in $pathsToNormalize) {
                    Convert-WUTextFileToUtf8Lf -Path $filePath
                }
            }
        } finally {
            try {
                $steppablePipeline.Dispose()
            } finally {
                Restore-WUContentFileAttribute -ReadOnlyPaths $readOnlyPaths
            }
        }
    }
}
