function Get-WUEnvironmentVariable {
    [CmdletBinding()]
    [OutputType([string])]
    param(
        [Parameter(
            Mandatory = $true,
            Position = 0,
            ValueFromPipeline = $true,
            ValueFromPipelineByPropertyName = $true
        )]
        [ValidateNotNullOrEmpty()]
        [ValidatePattern('^[^=\x00]+$')]
        [string[]]$Name,

        [Parameter()]
        [ValidateSet('Process', 'User', 'Machine')]
        [string[]]$Scope = 'Process',

        [Parameter()]
        [switch]$NoExpand
    )

    process {
        foreach ($inputName in $Name) {
            foreach ($targetScope in $Scope) {
                if ($targetScope -eq 'Process') {
                    [System.Environment]::GetEnvironmentVariable(
                        $inputName,
                        [System.EnvironmentVariableTarget]$targetScope
                    )
                    continue
                }

                Get-WUPersistentEnvironmentVariable -Name $inputName -Scope $targetScope -NoExpand:$NoExpand
            }
        }
    }
}
