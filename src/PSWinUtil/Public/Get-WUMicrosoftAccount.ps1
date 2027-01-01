function Get-WUMicrosoftAccount {
    [CmdletBinding()]
    [OutputType([string])]
    param()

    $path = 'Registry::HKEY_USERS\.DEFAULT\Software\Microsoft\IdentityCRL\StoredIdentities'
    if (Test-Path -LiteralPath $path) {
        Get-ChildItem -LiteralPath $path -ErrorAction Stop | ForEach-Object PSChildName
    }
}
