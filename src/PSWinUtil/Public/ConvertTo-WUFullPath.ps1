function ConvertTo-WUFullPath {
    [CmdletBinding()]
    [OutputType([string])]
    param(
        [Parameter(
            Mandatory = $true,
            Position = 0,
            ValueFromPipeline = $true,
            ValueFromPipelineByPropertyName = $true
        )]
        [Alias('FullName')]
        [ValidateNotNullOrEmpty()]
        [string[]]$Path
    )

    process {
        foreach ($inputPath in $Path) {
            $provider = $null
            $drive = $null
            $fullPath = $PSCmdlet.SessionState.Path.GetUnresolvedProviderPathFromPSPath(
                $inputPath,
                [ref]$provider,
                [ref]$drive
            )
            if ($provider.Name -ne 'FileSystem') {
                throw "The path must use the FileSystem provider: $inputPath"
            }

            $fullPath
        }
    }
}
