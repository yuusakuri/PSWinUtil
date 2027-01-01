function Set-WUJavaExtraCaCertificate {
    [CmdletBinding(SupportsShouldProcess = $true)]
    param(
        [Parameter(Mandatory = $true, Position = 0)]
        [Alias('Path', 'PSPath', 'LP')]
        [ValidateNotNullOrEmpty()]
        [string]$LiteralPath,

        [Parameter()]
        [ValidateSet('Process', 'User', 'Machine')]
        [string[]]$Scope = 'User'
    )

    $extraCertificatePath = ConvertTo-WUFullPath -Path $LiteralPath
    $cacertsPath = Join-Path -Path $env:JAVA_HOME -ChildPath 'lib\security\cacerts'
    Assert-WUCommand -Name 'keytool'

    if ($PSCmdlet.ShouldProcess($cacertsPath, 'Import the additional CA certificate')) {
        $keytoolArguments = @(
            '-import'
            '-trustcacerts'
            '-keystore'
            $cacertsPath
            '-storepass'
            'changeit'
            '-noprompt'
            '-alias'
            'extra_cert'
            '-file'
            $extraCertificatePath
        )
        Invoke-WUNativeCommand -Command 'keytool' -ArgumentList $keytoolArguments -CaptureOutput -ErrorAction Stop | Out-Null
    }

    Set-WUEnvironmentVariable -Name 'JAVA_TOOL_OPTIONS' -Value "-Djavax.net.ssl.trustStore=$cacertsPath" -Scope $Scope
}
