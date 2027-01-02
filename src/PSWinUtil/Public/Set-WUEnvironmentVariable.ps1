function Set-WUEnvironmentVariable {
    [CmdletBinding(
        DefaultParameterSetName = 'ByName',
        SupportsShouldProcess = $true
    )]
    param(
        [Parameter(
            Mandatory = $true,
            ParameterSetName = 'ByName',
            Position = 0,
            ValueFromPipelineByPropertyName = $true
        )]
        [ValidateNotNullOrEmpty()]
        [ValidatePattern('^[^=\x00]+$')]
        [string]$Name,

        [Parameter(
            Mandatory = $true,
            ParameterSetName = 'ByName',
            Position = 1,
            ValueFromPipelineByPropertyName = $true
        )]
        [AllowNull()]
        [object]$Value,

        [Parameter(
            Mandatory = $true,
            ParameterSetName = 'ByFile',
            Position = 0,
            ValueFromPipeline = $true,
            ValueFromPipelineByPropertyName = $true
        )]
        [ValidateNotNullOrEmpty()]
        [ValidateScript({ [System.IO.Path]::GetExtension($_) -ieq '.psd1' })]
        [SupportsWildcards()]
        [string[]]$Path,

        [Parameter(
            Mandatory = $true,
            ParameterSetName = 'ByLiteralFile',
            ValueFromPipelineByPropertyName = $true
        )]
        [Alias('PSPath', 'LP')]
        [ValidateNotNullOrEmpty()]
        [ValidateScript({ [System.IO.Path]::GetExtension($_) -ieq '.psd1' })]
        [string[]]$LiteralPath,

        [Parameter()]
        [ValidateSet('Process', 'User', 'Machine')]
        [string[]]$Scope = 'Process',

        [Parameter()]
        [switch]$PassThru
    )

    begin {
        $settings = @()
        $dataPaths = @()
    }

    process {
        if ($PSBoundParameters.ContainsKey('Name')) {
            if ($null -ne $Value -and $Value -isnot [string]) {
                throw 'The environment variable value must be a string or null.'
            }

            foreach ($targetScope in $Scope) {
                $settings += [pscustomobject]@{
                    Name = $Name
                    Value = $Value
                    Scope = $targetScope
                }
            }
        } elseif ($PSBoundParameters.ContainsKey('Path')) {
            $dataPaths += $Path
        } else {
            $dataPaths += $LiteralPath
        }
    }

    end {
        if ($PSBoundParameters.ContainsKey('Path')) {
            $settings = @(Import-WUEnvironmentVariableSetting -Path $dataPaths -Scope $Scope)
        } elseif ($PSBoundParameters.ContainsKey('LiteralPath')) {
            $importParameters = @{
                LiteralPath = $dataPaths
                Scope = $Scope
            }
            $settings = @(Import-WUEnvironmentVariableSetting @importParameters)
        }

        $persistentChanged = $false
        try {
            foreach ($setting in $settings) {
                $targetDescription = "$($setting.Scope) environment variable '$($setting.Name)'"
                $actionDescription = 'Set environment variable'
                if ([string]::IsNullOrEmpty($setting.Value)) {
                    $actionDescription = 'Remove environment variable'
                }

                if (-not $PSCmdlet.ShouldProcess($targetDescription, $actionDescription)) {
                    continue
                }

                if ($setting.Scope -eq 'Process') {
                    [System.Environment]::SetEnvironmentVariable(
                        $setting.Name,
                        $setting.Value,
                        [System.EnvironmentVariableTarget]$setting.Scope
                    )
                } else {
                    $changed = Set-WUPersistentEnvironmentVariable -Name $setting.Name -Value $setting.Value -Scope $setting.Scope
                    $persistentChanged = $persistentChanged -or $changed
                }
                if ($PassThru) {
                    $getParameters = @{
                        Name = $setting.Name
                        Scope = $setting.Scope
                        NoExpand = $setting.Scope -ne 'Process'
                    }
                    [pscustomobject]@{
                        Name = $setting.Name
                        Value = Get-WUEnvironmentVariable @getParameters
                        Scope = $setting.Scope
                    }
                }
            }
        } finally {
            if ($persistentChanged) {
                [PSWinUtil.EnvironmentChangeNotification]::Broadcast() | Out-Null
            }
        }
    }
}
