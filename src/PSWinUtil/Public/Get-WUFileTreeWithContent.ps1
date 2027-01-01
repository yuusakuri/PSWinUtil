function Get-WUFileTreeWithContent {
    [CmdletBinding(DefaultParameterSetName = 'Path')]
    [OutputType('PSWinUtil.FileTreeContent')]
    [OutputType([string])]
    param(
        [Parameter(
            ParameterSetName = 'Path',
            Position = 0,
            ValueFromPipeline = $true,
            ValueFromPipelineByPropertyName = $true
        )]
        [ValidateNotNullOrEmpty()]
        [SupportsWildcards()]
        [string[]]$Path = '.',

        [Parameter(
            Mandatory = $true,
            ParameterSetName = 'LiteralPath',
            Position = 0,
            ValueFromPipeline = $true,
            ValueFromPipelineByPropertyName = $true
        )]
        [Alias('PSPath', 'LP')]
        [ValidateNotNullOrEmpty()]
        [string[]]$LiteralPath,

        [Parameter()]
        [ValidateRange(0, [int]::MaxValue)]
        [int]$MinDepth = 1,

        [Parameter()]
        [ValidateRange(0, [int]::MaxValue)]
        [int]$MaxDepth = [int]::MaxValue,

        [Parameter()]
        [switch]$AsXml
    )

    begin {
        if ($MaxDepth -gt 0 -and $MinDepth -gt $MaxDepth) {
            throw 'MinDepth cannot be greater than MaxDepth.'
        }

        $utf8 = [System.Text.UTF8Encoding]::new($false, $true)

        if ($AsXml) {
            '<documents>'
        }
    }

    process {
        $resolveParameters = @{
            ParameterSetName = $PSCmdlet.ParameterSetName
            Path = $Path
            LiteralPath = $LiteralPath
        }
        $fullPaths = @(
            Resolve-WUPathFromParameterSet @resolveParameters |
                ConvertTo-WUFullPath
        )
        foreach ($fullPath in $fullPaths) {
            if ([System.IO.File]::Exists($fullPath)) {
                Write-WUFileTreeContentItem -Item ([System.IO.FileInfo]::new($fullPath)) -Utf8 $utf8 -AsXml:$AsXml
                continue
            }

            $stack = [System.Collections.Generic.Stack[object]]::new()
            $stack.Push([pscustomobject]@{
                    Item = [System.IO.DirectoryInfo]::new($fullPath)
                    Depth = 0
                })
            while ($stack.Count -gt 0) {
                $node = $stack.Pop()
                if ($node.Depth -ge $MinDepth) {
                    Write-WUFileTreeContentItem -Item $node.Item -Utf8 $utf8 -AsXml:$AsXml
                }

                $isDirectory = $node.Item -is [System.IO.DirectoryInfo]
                $isReparsePoint = ($node.Item.Attributes -band [System.IO.FileAttributes]::ReparsePoint) -ne 0
                $canReadChildren = $isDirectory -and -not $isReparsePoint
                if ($MaxDepth -gt 0 -and $node.Depth -ge $MaxDepth) {
                    $canReadChildren = $false
                }
                if (-not $canReadChildren) {
                    continue
                }

                $children = @(
                    $node.Item.EnumerateFileSystemInfos() |
                        Sort-Object -Property FullName -Descending
                )
                foreach ($child in $children) {
                    $stack.Push([pscustomobject]@{
                            Item = $child
                            Depth = $node.Depth + 1
                        })
                }
            }
        }
    }

    end {
        if ($AsXml) {
            '</documents>'
        }
    }
}
