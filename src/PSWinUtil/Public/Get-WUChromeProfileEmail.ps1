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
    Add-Type -AssemblyName System.Web.Extensions -ErrorAction Stop
    $serializer = [System.Web.Script.Serialization.JavaScriptSerializer]::new()
    $serializer.MaxJsonLength = [int]::MaxValue
    $data = $serializer.DeserializeObject([IO.File]::ReadAllText($file))
    if ($data -isnot [Collections.IDictionary]) {
        return
    }
    foreach ($account in $data['account_info']) {
        if ($account -is [Collections.IDictionary] -and $account['email'] -match '^[^\s@]+@[^\s@]+$') {
            return [string]$account['email']
        }
    }
    $google = $data['google']
    if ($google -is [Collections.IDictionary]) {
        $services = $google['services']
        if ($services -is [Collections.IDictionary] -and $services['username'] -match '^[^\s@]+@[^\s@]+$') {
            [string]$services['username']
        }
    }
}
