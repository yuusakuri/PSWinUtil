function New-WUSshKey {
    [Diagnostics.CodeAnalysis.SuppressMessageAttribute(
        'PSAvoidUsingPlainTextForPassword',
        '',
        Justification = 'ssh-keygen.exe requires passphrases as command arguments.'
    )]
    [CmdletBinding(SupportsShouldProcess = $true)]
    [OutputType([System.IO.FileInfo])]
    param(
        [Parameter(Mandatory = $true, Position = 0)]
        [Alias('KeyPath')]
        [ValidateNotNullOrEmpty()]
        [string]$Path,

        [Parameter()]
        [ValidateSet('ecdsa', 'rsa')]
        [string]$Type = 'ecdsa',

        [Parameter()]
        [int]$Bits,

        [Parameter()]
        [AllowEmptyString()]
        [string]$Comment = '',

        [Parameter()]
        [AllowEmptyString()]
        [string]$Passphrase = '',

        [Parameter()]
        [switch]$Force
    )

    # ssh-keygen.exe creates a deprecated P-256 key when the ECDSA size is omitted.
    if (-not $PSBoundParameters.ContainsKey('Bits')) {
        $Bits = if ($Type -eq 'ecdsa') { 384 } else { 3072 }
    }
    if ($Type -eq 'ecdsa' -and $Bits -notin 384, 521) {
        throw "Bits must be 384 or 521 for an ECDSA key: $Bits"
    }
    if ($Type -eq 'rsa' -and $Bits -lt 3072) {
        throw "Bits must be 3072 or more for an RSA key: $Bits"
    }

    $keyPath = ConvertTo-WUFullPath -Path $Path
    $publicKeyPath = "$keyPath.pub"
    $keyExists = Test-Path -LiteralPath $keyPath
    $publicKeyExists = Test-Path -LiteralPath $publicKeyPath
    if (($keyExists -or $publicKeyExists) -and -not $Force) {
        throw "An SSH key file already exists. Use Force to replace it: $keyPath"
    }

    if (-not $PSCmdlet.ShouldProcess($keyPath, 'Create SSH key')) {
        return
    }

    Get-Command -Name 'ssh-keygen.exe' -CommandType Application -ErrorAction Stop | Out-Null

    $parentPath = Split-Path -Path $keyPath -Parent
    if (-not (Test-Path -LiteralPath $parentPath -PathType Container)) {
        New-Item -Path $parentPath -ItemType Directory -Force | Out-Null
    }
    if ($keyExists) {
        Remove-Item -LiteralPath $keyPath -Force
    }
    if ($publicKeyExists) {
        Remove-Item -LiteralPath $publicKeyPath -Force
    }

    $arguments = @('-q', '-t', $Type, '-b', [string]$Bits, '-C', $Comment, '-N', $Passphrase, '-f', $keyPath)

    Invoke-WUNativeCommand -Command 'ssh-keygen.exe' -ArgumentList $arguments -CaptureOutput -ErrorAction Stop | Out-Null
    Assert-WUPathProperty -LiteralPath $keyPath, $publicKeyPath

    Get-Item -LiteralPath $keyPath
}
