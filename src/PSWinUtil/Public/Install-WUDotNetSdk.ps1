function Install-WUDotNetSdk {
    [CmdletBinding(SupportsShouldProcess = $true)]
    param(
        [ValidateRange(5, 99)]
        [int]$MajorVersion = 10,

        [ValidateNotNullOrEmpty()]
        [string]$Version
    )

    $packageId = "Microsoft.DotNet.SDK.$MajorVersion"
    $target = if ($PSBoundParameters.ContainsKey('Version')) { "$packageId $Version" } else { $packageId }
    if (-not $PSCmdlet.ShouldProcess($target, 'Install .NET SDK')) {
        return
    }

    $parameters = Select-WUBoundParameter -BoundParameters $PSBoundParameters -Name 'Version'
    Install-WUWingetPackage -Id "Microsoft.DotNet.SDK.$MajorVersion" @parameters -WhatIf:$false -Confirm:$false -ErrorAction Stop
}
