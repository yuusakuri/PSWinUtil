function Test-WUAndroidEmulatorPort {
    [CmdletBinding()]
    [OutputType([bool])]
    param(
        [Parameter(Mandatory = $true, Position = 0, ValueFromPipeline = $true)]
        [ValidateNotNullOrEmpty()]
        [ValidateRange(5554, 5682)]
        [ValidateScript({ $_ % 2 -eq 0 })]
        [int[]]$Port
    )

    begin {
        $unavailablePorts = @(Get-WUAndroidEmulatorUnavailablePort -ErrorAction Stop)
    }

    process {
        foreach ($candidatePort in $Port) {
            $candidatePort -notin $unavailablePorts
        }
    }
}
