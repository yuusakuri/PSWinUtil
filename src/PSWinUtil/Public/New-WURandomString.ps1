function New-WURandomString {
    [Diagnostics.CodeAnalysis.SuppressMessageAttribute(
        'PSUseShouldProcessForStateChangingFunctions',
        '',
        Justification = 'The function creates a string and does not change external state.'
    )]
    [CmdletBinding()]
    [OutputType([string])]
    param(
        [Parameter(Mandatory = $true, Position = 0)]
        [ValidateRange(1, [int]::MaxValue)]
        [int]$Length
    )

    $characters = 'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789'
    $characterCount = $characters.Length
    $maximumAcceptedByte = [int]([math]::Floor(256 / $characterCount) * $characterCount)
    $builder = [System.Text.StringBuilder]::new($Length)
    $randomNumberGenerator = [System.Security.Cryptography.RandomNumberGenerator]::Create()
    $randomByte = [byte[]]::new(1)
    try {
        while ($builder.Length -lt $Length) {
            $randomNumberGenerator.GetBytes($randomByte)
            if (($randomByte | Select-Object -First 1) -ge $maximumAcceptedByte) {
                continue
            }

            $characterIndex = [int](($randomByte | Select-Object -First 1) % $characterCount)
            $builder.Append($characters[$characterIndex]) | Out-Null
        }
    } finally {
        $randomNumberGenerator.Dispose()
    }

    $builder.ToString()
}
