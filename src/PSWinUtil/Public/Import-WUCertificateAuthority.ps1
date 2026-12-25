function Import-WUCertificateAuthority {
    <#
    .SYNOPSIS
    Imports a public CA certificate into a Windows trusted root store.

    .DESCRIPTION
    Imports a public CA certificate into a Windows trusted root store.

    .PARAMETER LiteralPath
    Specifies a file system path without wildcard expansion.

    .PARAMETER Location
    Selects the current user or local machine trusted root store.

    .PARAMETER ExpectedThumbprint
    Checks the selected certificate against this thumbprint.

    .EXAMPLE
    Import-WUCertificateAuthority -LiteralPath '.\organization-root.cer' -WhatIf

    Imports a public CA certificate into a Windows trusted root store.
    #>
    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    param(
        [Parameter(Mandatory = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$LiteralPath,

        [ValidateSet('CurrentUser', 'LocalMachine')]
        [string]$Location = 'CurrentUser',

        [ValidatePattern('^[A-Fa-f0-9]{40}$')]
        [string]$ExpectedThumbprint
    )

    if (-not $PSCmdlet.ShouldProcess("$Location ($LiteralPath)", 'Imports a public CA certificate into a Windows trusted root store')) {
        return
    }

    $file = Get-Item -LiteralPath $LiteralPath -ErrorAction Stop
    # GetCertContentType throws for a file that holds no certificate data at all.
    $contentType = try {
        [Security.Cryptography.X509Certificates.X509Certificate2]::GetCertContentType($file.FullName)
    } catch {
        [Security.Cryptography.X509Certificates.X509ContentType]::Unknown
    }
    if ($contentType -ne [Security.Cryptography.X509Certificates.X509ContentType]::Cert) {
        throw 'Specify a single public certificate file.'
    }
    $certificate = [Security.Cryptography.X509Certificates.X509Certificate2]::new($file.FullName)
    try {
        $constraints = $certificate.Extensions['2.5.29.19']
        if (-not $constraints -or -not ([Security.Cryptography.X509Certificates.X509BasicConstraintsExtension]$constraints).CertificateAuthority) {
            throw 'The certificate is not a CA certificate.'
        }
        if ($ExpectedThumbprint -and $certificate.Thumbprint -ine $ExpectedThumbprint) {
            throw 'The certificate thumbprint does not match the requested value.'
        }
        $store = [Security.Cryptography.X509Certificates.X509Store]::new('Root', $Location)
        try {
            $store.Open([Security.Cryptography.X509Certificates.OpenFlags]::ReadWrite)
            $store.Add($certificate)
        } finally {
            $store.Dispose()
        }
    } finally {
        $certificate.Dispose()
    }
}
