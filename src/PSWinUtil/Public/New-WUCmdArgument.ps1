function New-WUCmdArgument {
    [Diagnostics.CodeAnalysis.SuppressMessageAttribute(
        'PSUseShouldProcessForStateChangingFunctions',
        '',
        Justification = 'The function formats a string without changing state.'
    )]
    [CmdletBinding()]
    [OutputType([string])]
    param(
        [Parameter(Mandatory = $true, Position = 0)]
        [ValidateNotNullOrEmpty()]
        [string]$CommandPath,

        [Parameter(Position = 1)]
        [AllowEmptyCollection()]
        [AllowEmptyString()]
        [string[]]$ArgumentList = @()
    )

    if ($CommandPath -match '[\x00-\x1F\x7F"%!]') {
        throw 'The batch command path is invalid.'
    }

    $arguments = @($ArgumentList | ConvertTo-WUCmdArgument)
    $result = '/e:on /v:off /d /c ""{0}"' -f $CommandPath
    if ($arguments.Count -gt 0) {
        $result += ' ' + ($arguments -join ' ')
    }
    $result + '"'
}
