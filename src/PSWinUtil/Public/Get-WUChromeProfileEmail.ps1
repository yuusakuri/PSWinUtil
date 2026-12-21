function Get-WUChromeProfileEmail {
    <#
    .SYNOPSIS
    Gets the recorded email address from a Chrome profile.

    .DESCRIPTION
    Gets the recorded email address from a Chrome profile.

    .PARAMETER ProfilePath
    Specifies the Chrome profile directory.

    .EXAMPLE
    Get-WUChromeProfileEmail -ProfilePath 'C:\Chrome\Default'

    Gets the recorded email address from a Chrome profile.
    #>
    [CmdletBinding()]
    [OutputType([string])]
    param(
        [Parameter(Mandatory = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$ProfilePath
    )

    $file = Join-Path -Path $ProfilePath -ChildPath 'Preferences'
    $data = Get-Content -LiteralPath $file -Raw -Encoding UTF8 -ErrorAction Stop | ConvertFrom-Json -ErrorAction Stop
    foreach ($account in $data.account_info) {
        if ($account.email -match '^[^\s@]+@[^\s@]+$') {
            return [string]$account.email
        }
    }
    if ($data.google.services.username -match '^[^\s@]+@[^\s@]+$') {
        [string]$data.google.services.username
    }
}
