function ConvertTo-WUPSStringLiteral {
    [CmdletBinding()]
    [OutputType([string])]
    param(
        [Parameter(
            Mandatory = $true,
            Position = 0,
            ValueFromPipeline = $true
        )]
        [AllowEmptyString()]
        [ValidateNotNull()]
        [string[]]$InputObject,

        [Parameter()]
        [ValidateSet('Single', 'Double')]
        [string]$QuoteType = 'Single'
    )

    process {
        foreach ($value in $InputObject) {
            switch ($QuoteType) {
                'Single' {
                    "'{0}'" -f $value.Replace("'", "''")
                }
                'Double' {
                    $escapedValue = $value.Replace('`', '``').Replace('"', '`"').Replace('$', '`$')
                    '"{0}"' -f $escapedValue
                }
            }
        }
    }
}
