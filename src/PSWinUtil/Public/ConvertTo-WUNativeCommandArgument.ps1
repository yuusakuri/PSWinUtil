function ConvertTo-WUNativeCommandArgument {
    [CmdletBinding()]
    [OutputType([string])]
    param(
        [Parameter(
            Mandatory = $true,
            Position = 0,
            ValueFromPipeline = $true,
            ValueFromPipelineByPropertyName = $true
        )]
        [AllowEmptyString()]
        [ValidateNotNull()]
        [string[]]$Argument
    )

    process {
        foreach ($inputArgument in $Argument) {
            if ($PSVersionTable.PSEdition -eq 'Desktop' -and $inputArgument.Length -eq 0) {
                '""'
            } else {
                $inputArgument
            }
        }
    }
}
