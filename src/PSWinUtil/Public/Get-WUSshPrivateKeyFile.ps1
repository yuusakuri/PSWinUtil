function Get-WUSshPrivateKeyFile {
    <#
    .SYNOPSIS
    Lists files with a supported private SSH key header.

    .DESCRIPTION
    Lists files with a supported private SSH key header.

    .PARAMETER LiteralPath
    Specifies a file system path without wildcard expansion.

    .EXAMPLE
    Get-WUSshPrivateKeyFile

    Lists files with a supported private SSH key header.
    #>
    [CmdletBinding()]
    [OutputType([IO.FileInfo])]
    param(
        [ValidateNotNullOrEmpty()]
        [string]$LiteralPath = (Join-Path -Path $HOME -ChildPath '.ssh')
    )

    foreach ($file in (Get-ChildItem -LiteralPath $LiteralPath -File -Force -ErrorAction Stop)) {
        if ($file.Attributes -band [IO.FileAttributes]::ReparsePoint) { continue }
        $reader = [IO.StreamReader]::new($file.FullName)
        try {
            $preview = [char[]]::new(55)
            $length = $reader.ReadBlock($preview, 0, $preview.Length)
            $header = [string]::new($preview, 0, $length)
            if ($header -match '^-----BEGIN (OPENSSH |RSA |DSA |EC |ENCRYPTED )?PRIVATE KEY-----' -or $header -match '^PuTTY-User-Key-File-\d+:') {
                $file
            }
        } finally {
            $reader.Dispose()
        }
    }
}
