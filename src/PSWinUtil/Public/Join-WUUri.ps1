function Join-WUUri {
    [CmdletBinding()]
    [OutputType([uri])]
    param(
        [Parameter(
            Mandatory = $true,
            Position = 0,
            ValueFromPipeline = $true,
            ValueFromPipelineByPropertyName = $true
        )]
        [ValidateNotNull()]
        [uri[]]$BaseUri,

        [Parameter(Mandatory = $true, Position = 1)]
        [ValidateNotNullOrEmpty()]
        [string]$RelativeUri
    )

    process {
        foreach ($inputBaseUri in $BaseUri) {
            if (-not $inputBaseUri.IsAbsoluteUri) {
                throw "BaseUri must be absolute: $inputBaseUri"
            }

            [uri]::new($inputBaseUri, $RelativeUri)
        }
    }
}
