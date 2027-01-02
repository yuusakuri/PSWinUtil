function Start-WUPSScriptAsAdmin {
    [CmdletBinding(
        DefaultParameterSetName = 'Path',
        SupportsShouldProcess = $true
    )]
    param(
        [Parameter(
            Mandatory = $true,
            ParameterSetName = 'Path',
            Position = 0,
            ValueFromPipeline = $true,
            ValueFromPipelineByPropertyName = $true
        )]
        [Alias('FullName')]
        [ValidateNotNullOrEmpty()]
        [SupportsWildcards()]
        [string]$Path,

        [Parameter(
            Mandatory = $true,
            ParameterSetName = 'LiteralPath',
            ValueFromPipelineByPropertyName = $true
        )]
        [Alias('PSPath', 'LP')]
        [ValidateNotNullOrEmpty()]
        [string]$LiteralPath,

        [Parameter()]
        [AllowEmptyCollection()]
        [AllowEmptyString()]
        [string[]]$ArgumentList = @()
    )

    process {
        $resolveParameters = @{
            ParameterSetName = $PSCmdlet.ParameterSetName
            Path = $Path
            LiteralPath = $LiteralPath
            DenyMultiplePaths = $true
        }
        $fullPath = Resolve-WUPathFromParameterSet @resolveParameters |
            ConvertTo-WUFullPath
        if ([System.IO.Path]::GetExtension($fullPath) -ine '.ps1') {
            throw "The script must use the .ps1 extension: $fullPath"
        }
        Assert-WUPSScript -LiteralPath $fullPath

        $quotedArguments = [System.Collections.Generic.List[string]]::new()
        $quotedArguments.Add((ConvertTo-WUPSStringLiteral -InputObject $fullPath))
        foreach ($argument in $ArgumentList) {
            $quotedArguments.Add((ConvertTo-WUPSStringLiteral -InputObject $argument))
        }
        $scriptCommand = '& {0}' -f ($quotedArguments -join ' ')
        $encodedCommand = [Convert]::ToBase64String([System.Text.Encoding]::Unicode.GetBytes($scriptCommand))
        $processArguments = @('-NoProfile', '-EncodedCommand', $encodedCommand)

        if ($PSCmdlet.ShouldProcess($fullPath, 'Start PowerShell script as administrator')) {
            Start-Process -FilePath 'powershell.exe' -ArgumentList $processArguments -Verb 'RunAs'
        }
    }
}
