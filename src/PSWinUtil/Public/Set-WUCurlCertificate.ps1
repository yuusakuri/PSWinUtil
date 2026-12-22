function Set-WUCurlCertificate {
    <#
    .SYNOPSIS
    Sets a PEM certificate bundle for curl using CURL_CA_BUNDLE.

    .DESCRIPTION
    Sets a PEM certificate bundle for curl using CURL_CA_BUNDLE.

    .PARAMETER LiteralPath
    Specifies a file system path without wildcard expansion.

    .PARAMETER Scope
    Specifies where the setting is written.

    .EXAMPLE
    Set-WUCurlCertificate -LiteralPath '.\example.txt'

    Sets a PEM certificate bundle for curl using CURL_CA_BUNDLE.
    #>
    [CmdletBinding(SupportsShouldProcess = $true)]
    param(
        [Parameter(Mandatory = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$LiteralPath,

        [ValidateSet('Process', 'User')]
        [string[]]$Scope = @('Process', 'User')
    )

    if (-not $PSCmdlet.ShouldProcess($LiteralPath, 'Sets a PEM certificate bundle for curl using CURL_CA_BUNDLE')) {
        return
    }

    $certificate = Get-Item -LiteralPath $LiteralPath -ErrorAction Stop
    if ($certificate.PSIsContainer -or -not (Select-String -LiteralPath $certificate.FullName -SimpleMatch '-----BEGIN CERTIFICATE-----' -Quiet -ErrorAction Stop)) {
        throw 'Specify a PEM file containing one or more CA certificates.'
    }
    $version = Invoke-WUNativeCommand -Command 'curl.exe' -ArgumentList @('--version') -CaptureOutput -Confirm:$false -ErrorAction Stop
    if ($version.StandardOutput -match '(?im)^curl[ \t].*[ \t]Schannel(?:/[^\s]+)?(?:\s|$)') {
        throw 'curl uses Schannel, which ignores CURL_CA_BUNDLE. Specify the CA bundle with curl --cacert.'
    }

    Set-WUEnvironmentVariable -Name 'CURL_CA_BUNDLE' -Value $certificate.FullName -Scope $Scope -Confirm:$false -ErrorAction Stop
}
