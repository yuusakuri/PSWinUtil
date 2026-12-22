function Move-WUSdkPathToFront {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$Path,

        [Parameter(Mandatory = $true)]
        [string[]]$Scope
    )

    foreach ($targetScope in $Scope) {
        $current = Get-WUEnvironmentVariable -Name 'Path' -Scope $targetScope -NoExpand
        $remaining = @(Split-WUPathEnvironmentVariable -Value $current | Where-Object {
                -not (Compare-WUPath -ReferencePath $_ -DifferencePath $Path -Scope $targetScope)
            })
        $updated = Join-WUPathEnvironmentVariable -Path (@($Path) + $remaining)
        if ($current -cne $updated) {
            Set-WUEnvironmentVariable -Name 'Path' -Value $updated -Scope $targetScope -Confirm:$false -ErrorAction Stop
        }
    }
}
