function ConvertTo-WUCmdArgument {
    [CmdletBinding()]
    [OutputType([string])]
    param(
        [Parameter(Mandatory = $true, Position = 0, ValueFromPipeline = $true, ValueFromPipelineByPropertyName = $true)]
        [AllowEmptyString()]
        [ValidateNotNull()]
        [string[]]$Argument
    )

    process {
        foreach ($inputArgument in $Argument) {
            if ($inputArgument -match '[\x00-\x1F\x7F"%!]' -or $inputArgument.EndsWith('\')) {
                throw 'A batch command argument cannot contain a control character, double quote, percent sign, exclamation mark, or trailing backslash.'
            }

            if ($inputArgument.Length -eq 0 -or $inputArgument -match '[\s&<>|^()]') {
                '"{0}"' -f $inputArgument
            } else {
                $inputArgument
            }
        }
    }
}
