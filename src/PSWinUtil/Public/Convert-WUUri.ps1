function Convert-WUUri {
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
        [uri[]]$Uri,

        [Parameter()]
        [switch]$WithoutQuery,

        [Parameter()]
        [switch]$WithoutFragment
    )

    begin {
        if (-not $WithoutQuery -and -not $WithoutFragment) {
            throw 'WithoutQuery or WithoutFragment must be specified.'
        }
    }

    process {
        foreach ($inputUri in $Uri) {
            if (-not $inputUri.IsAbsoluteUri) {
                throw "Uri must be absolute: $inputUri"
            }

            $builder = [System.UriBuilder]::new($inputUri)
            if ($WithoutQuery) {
                $builder.Query = [string]::Empty
            }
            if ($WithoutFragment) {
                $builder.Fragment = [string]::Empty
            }

            $builder.Uri
        }
    }
}
