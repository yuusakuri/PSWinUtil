function Edit-WUSshKey {
    [Diagnostics.CodeAnalysis.SuppressMessageAttribute(
        'PSAvoidUsingPlainTextForPassword',
        '',
        Justification = 'ssh-keygen.exe requires passphrases as command arguments.'
    )]
    [CmdletBinding(
        DefaultParameterSetName = 'PassphrasePath',
        SupportsShouldProcess = $true
    )]
    [OutputType([System.IO.FileInfo])]
    param(
        [Parameter(
            Mandatory = $true,
            ParameterSetName = 'PassphrasePath',
            Position = 0
        )]
        [Parameter(
            Mandatory = $true,
            ParameterSetName = 'CommentPath',
            Position = 0
        )]
        [Alias('KeyPath')]
        [ValidateNotNullOrEmpty()]
        [SupportsWildcards()]
        [string]$Path,

        [Parameter(
            Mandatory = $true,
            ParameterSetName = 'PassphraseLiteralPath'
        )]
        [Parameter(
            Mandatory = $true,
            ParameterSetName = 'CommentLiteralPath'
        )]
        [Alias('PSPath', 'LP')]
        [ValidateNotNullOrEmpty()]
        [string]$LiteralPath,

        [Parameter(Mandatory = $true, ParameterSetName = 'PassphrasePath')]
        [Parameter(Mandatory = $true, ParameterSetName = 'PassphraseLiteralPath')]
        [AllowEmptyString()]
        [string]$NewPassphrase,

        [Parameter(Mandatory = $true, ParameterSetName = 'CommentPath')]
        [Parameter(Mandatory = $true, ParameterSetName = 'CommentLiteralPath')]
        [AllowEmptyString()]
        [string]$Comment,

        [Parameter(Mandatory = $true)]
        [AllowEmptyString()]
        [string]$CurrentPassphrase
    )

    $resolveParameters = @{
        ParameterSetName = $PSCmdlet.ParameterSetName
        Path = $Path
        LiteralPath = $LiteralPath
        PathSetName = 'PassphrasePath', 'CommentPath'
        LiteralPathSetName = 'PassphraseLiteralPath', 'CommentLiteralPath'
        DenyMultiplePaths = $true
    }
    $fullKeyPath = Resolve-WUPathFromParameterSet @resolveParameters |
        ConvertTo-WUFullPath

    $argumentParameters = @{
        KeyPath = $fullKeyPath
        CurrentPassphrase = $CurrentPassphrase
    }
    if ($PSBoundParameters.ContainsKey('NewPassphrase')) {
        $argumentParameters.NewPassphrase = $NewPassphrase
        $action = 'Change SSH key passphrase'
    } else {
        $argumentParameters.Comment = $Comment
        $action = 'Change SSH key comment'
    }
    $arguments = @(New-WUSshKeyEditArgument @argumentParameters)

    if (-not $PSCmdlet.ShouldProcess($fullKeyPath, $action)) {
        return
    }

    Invoke-WUNativeCommand -Command 'ssh-keygen.exe' -ArgumentList $arguments -CaptureOutput -ErrorAction Stop | Out-Null

    Get-Item -LiteralPath $fullKeyPath
}
