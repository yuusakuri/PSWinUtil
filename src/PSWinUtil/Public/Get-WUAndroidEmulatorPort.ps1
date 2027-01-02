function Get-WUAndroidEmulatorPort {
    [CmdletBinding()]
    [OutputType([int])]
    param(
        [Parameter()]
        [ValidateRange(1, 64)]
        [int]$Count = 1
    )

    $unavailablePorts = @(Get-WUAndroidEmulatorUnavailablePort -ErrorAction Stop)
    Select-WUAndroidEmulatorPort -UnavailablePort $unavailablePorts -Count $Count
}
