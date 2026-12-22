function Get-WUFlutterReleaseArchitecture {
    [CmdletBinding()]
    [OutputType([string])]
    param(
        [Parameter(Mandatory = $true)]
        [object]$Release
    )

    foreach ($field in 'arch', 'dart_sdk_arch') {
        $architecture = [string]$Release.$field
        if (-not [string]::IsNullOrWhiteSpace($architecture)) {
            return $architecture
        }
    }
    return 'x64'
}
