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
        [ValidateSet('dsa', 'ecdsa', 'ecdsa-sk', 'ed25519', 'ed25519-sk', 'rsa')]
        [string]$Type = 'rsa',

        [Parameter()]
        [ValidateRange(256, [int]::MaxValue)]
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

    $arguments = @('-q', '-t', $Type)
    if ($PSBoundParameters.ContainsKey('Bits')) {
        $arguments += @('-b', [string]$Bits)
    }
    $arguments += @('-C', $Comment, '-N', $Passphrase, '-f', $keyPath)

    Invoke-WUNativeCommand -Command 'ssh-keygen.exe' -ArgumentList $arguments -CaptureOutput -ErrorAction Stop | Out-Null
    Assert-WUPathProperty -LiteralPath $keyPath, $publicKeyPath

    Get-Item -LiteralPath $keyPath
}
