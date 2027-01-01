function Disable-WUCommandOverride {
    [Diagnostics.CodeAnalysis.SuppressMessageAttribute(
        'PSShouldProcess',
        '',
        Justification = 'The command override function evaluates ShouldProcess for each delegated change.'
    )]
    [CmdletBinding(SupportsShouldProcess = $true)]
    param(
        [Parameter(Mandatory = $true, Position = 0, ValueFromPipeline = $true)]
        [ValidateSet(
            'Get-Content',
            'Set-Content',
            'Add-Content',
            'Out-File'
        )]
        [string[]]$Name
    )

    process {
        $shouldProcessParameters = Select-WUBoundParameter -BoundParameters $PSBoundParameters -Name 'WhatIf', 'Confirm'
        Set-WUCommandOverride -Name $Name -Enabled:$false @shouldProcessParameters
    }
}
