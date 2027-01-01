function Split-WUNewLine {
    [CmdletBinding()]
    [OutputType([string])]
    param(
        [Parameter(Mandatory = $true, Position = 0, ValueFromPipeline = $true)]
        [AllowEmptyString()]
        [string]$InputObject
    )

    process {
        $InputObject -split '\r?\n'
    }
}
