function Out-File {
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
        DefaultParameterSetName = 'ByPath',
        SupportsShouldProcess = $true,
        ConfirmImpact = 'Medium'
    )]
    param(
        [Parameter(ParameterSetName = 'ByPath', Mandatory = $true, Position = 0)]
        [Alias('Path')]
        [string]$FilePath,

        [Parameter(
            ParameterSetName = 'ByLiteralPath',
            Mandatory = $true,
            ValueFromPipelineByPropertyName = $true
        )]
        [Alias('PSPath', 'LP')]
        [string]$LiteralPath,

        [Parameter(Position = 1)]
        [ValidateSet(
            'ASCII',
            'BigEndianUnicode',
            'Default',
            'OEM',
            'String',
            'Unicode',
            'Unknown',
            'UTF7',
            'UTF8',
            'UTF32'
        )]
        [string]$Encoding,

        [Parameter()]
        [switch]$Append,

        [Parameter()]
        [switch]$Force,

        [Parameter()]
        [Alias('NoOverwrite')]
        [switch]$NoClobber,

        [Parameter()]
        [ValidateRange(2, [int]::MaxValue)]
        [int]$Width,

        [Parameter()]
        [switch]$NoNewline,

        [Parameter(ValueFromPipeline = $true)]
        [psobject]$InputObject
    )

    begin {
        $targetPath = $FilePath
        if ($PSBoundParameters.ContainsKey('LiteralPath')) {
            $targetPath = $LiteralPath
        }
        $action = 'Write formatted file content'
        if ($Append) {
            $action = 'Append formatted file content'
        }
        $approved = $PSCmdlet.ShouldProcess($targetPath, $action)
        if (-not $approved) {
            return
        }

        $outBuffer = $null
        if ($PSBoundParameters.TryGetValue('OutBuffer', [ref]$outBuffer)) {
            $PSBoundParameters.OutBuffer = 1
        }
        if (-not $PSBoundParameters.ContainsKey('Encoding')) {
            $PSBoundParameters.Encoding = 'UTF8'
        }
        $normalizeOutput = $PSBoundParameters.Encoding -ieq 'UTF8'

        if ($normalizeOutput) {
            $fullPath = ConvertTo-WUFullPath -Path $targetPath
            $targetExists = [System.IO.File]::Exists($fullPath)
            if ($NoClobber -and -not $Append -and $targetExists) {
                throw "The file '$targetPath' already exists."
            }
            $restoreReadOnly = $false
            if ($targetExists) {
                $attributes = [System.IO.File]::GetAttributes($fullPath)
                $isReadOnly = ($attributes -band [System.IO.FileAttributes]::ReadOnly) -ne 0
                if ($isReadOnly -and -not $Force) {
                    throw "The file '$targetPath' is read-only. Use Force to write it."
                }
                if ($isReadOnly) {
                    $restoreReadOnly = $true
                    $writableAttributes = $attributes -band (-bnot [System.IO.FileAttributes]::ReadOnly)
                    [System.IO.File]::SetAttributes($fullPath, $writableAttributes)
                }
            }

            $fileStream = $null
            $streamWriter = $null
            $formatPipeline = $null
            try {
                if ($Append -and $targetExists) {
                    Convert-WUTextFileToUtf8Lf -Path $fullPath
                }
                $fileMode = [System.IO.FileMode]::Create
                if ($Append) {
                    $fileMode = [System.IO.FileMode]::Append
                }
                $fileStream = [System.IO.FileStream]::new(
                    $fullPath,
                    $fileMode,
                    [System.IO.FileAccess]::Write,
                    [System.IO.FileShare]::Read
                )
                $streamWriter = [System.IO.StreamWriter]::new(
                    $fileStream,
                    [System.Text.UTF8Encoding]::new($false)
                )
                $streamWriter.NewLine = "`n"

                $formatParameters = @{ Stream = $true }
                if ($PSBoundParameters.ContainsKey('Width')) {
                    $formatParameters.Width = $Width
                }
                $outStringCommand = $ExecutionContext.InvokeCommand.GetCommand(
                    'Microsoft.PowerShell.Utility\Out-String',
                    [System.Management.Automation.CommandTypes]::Cmdlet
                )
                $formatScript = { & $outStringCommand @formatParameters }
                $formatPipeline = $formatScript.GetSteppablePipeline($MyInvocation.CommandOrigin)
                $formatPipeline.Begin($true)
            } catch {
                Close-WUOutFile -FormatPipeline $formatPipeline -StreamWriter $streamWriter -FileStream $fileStream -FullPath $fullPath -RestoreReadOnly:$restoreReadOnly
                throw
            }
        } else {
            $PSBoundParameters.Remove('WhatIf') | Out-Null
            $wrappedCommand = $ExecutionContext.InvokeCommand.GetCommand(
                'Microsoft.PowerShell.Utility\Out-File',
                [System.Management.Automation.CommandTypes]::Cmdlet
            )
            $commandScript = { & $wrappedCommand @PSBoundParameters }
            $steppablePipeline = $commandScript.GetSteppablePipeline($MyInvocation.CommandOrigin)
            $steppablePipeline.Begin($PSCmdlet)
        }
    }

    process {
        if ($approved) {
            try {
                if ($normalizeOutput) {
                    Write-WUOutFileLine -StreamWriter $streamWriter -Line @($formatPipeline.Process($InputObject)) -NoNewline:$NoNewline
                } else {
                    $steppablePipeline.Process($_)
                }
            } catch {
                if ($normalizeOutput) {
                    Close-WUOutFile -FormatPipeline $formatPipeline -StreamWriter $streamWriter -FileStream $fileStream -FullPath $fullPath -RestoreReadOnly:$restoreReadOnly
                } else {
                    $steppablePipeline.Dispose()
                }
                throw
            }
        }
    }

    end {
        if (-not $approved) {
            return
        }
        if ($normalizeOutput) {
            try {
                Write-WUOutFileLine -StreamWriter $streamWriter -Line @($formatPipeline.End()) -NoNewline:$NoNewline
            } finally {
                Close-WUOutFile -FormatPipeline $formatPipeline -StreamWriter $streamWriter -FileStream $fileStream -FullPath $fullPath -RestoreReadOnly:$restoreReadOnly
            }
        } else {
            try {
                $steppablePipeline.End()
            } finally {
                $steppablePipeline.Dispose()
            }
        }
    }
}
