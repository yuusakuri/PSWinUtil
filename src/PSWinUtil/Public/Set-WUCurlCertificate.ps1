function Set-WUCurlCertificate {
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
