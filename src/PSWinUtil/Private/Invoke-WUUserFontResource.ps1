function Invoke-WUUserFontResource {
    [CmdletBinding()]
    [OutputType([bool])]
    param(
        [Parameter(Mandatory = $true)]
        [ValidateSet('Load', 'Unload', 'Broadcast')]
        [string]$Action,

        [string]$Path
    )

    switch ($Action) {
        'Load' { [PSWinUtil.UserFontResource]::Load($Path) }
        'Unload' { [PSWinUtil.UserFontResource]::Unload($Path) }
        'Broadcast' { [PSWinUtil.UserFontResource]::Broadcast() }
    }
}
