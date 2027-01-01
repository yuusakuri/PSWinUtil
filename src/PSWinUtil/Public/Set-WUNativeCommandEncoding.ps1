function Set-WUNativeCommandEncoding {
    [Diagnostics.CodeAnalysis.SuppressMessageAttribute(
        'PSAvoidGlobalVars',
        '',
        Justification = 'Windows PowerShell reads the native pipeline encoding from the global OutputEncoding variable.'
    )]
    [CmdletBinding(SupportsShouldProcess = $true)]
    param()

    if (-not $PSCmdlet.ShouldProcess('Current PowerShell process', 'Set native command encoding to UTF-8')) {
        return
    }

    $encoding = [System.Text.UTF8Encoding]::new($false)
    [Console]::InputEncoding = $encoding
    [Console]::OutputEncoding = $encoding
    $global:OutputEncoding = $encoding
}
