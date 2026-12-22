function Get-WUMicrosoftAccount {
    <#
    .SYNOPSIS
    Lists Microsoft account identities registered in Windows.

    .DESCRIPTION
    Lists Microsoft account identities registered in Windows.

    .EXAMPLE
    Get-WUMicrosoftAccount

    Lists Microsoft account identities registered in Windows.
    #>
    [CmdletBinding()]
    [OutputType([string])]
    param()

    $path = 'Registry::HKEY_USERS\.DEFAULT\Software\Microsoft\IdentityCRL\StoredIdentities'
    if (Test-Path -LiteralPath $path) {
        Get-ChildItem -LiteralPath $path -ErrorAction Stop | ForEach-Object PSChildName
    }
}
