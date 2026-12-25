function Start-WURedirectedInputProcess {
    <#
    .SYNOPSIS
    Starts a process whose standard input begins with the data written to it.

    .DESCRIPTION
    Windows PowerShell writes the preamble of the console input encoding into redirected standard input when the process starts. With a UTF-8 console, that preamble is a byte order mark, which programs such as Git and Docker read as part of the first line. This function starts the process with UTF-8 without a byte order mark, which Git and Docker expect, and then restores the console input encoding.

    .PARAMETER Process
    Specifies a process whose start information redirects standard input.

    .EXAMPLE
    Start-WURedirectedInputProcess -Process $process

    Starts the configured process.
    #>
    [Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSUseShouldProcessForStateChangingFunctions', '', Justification = 'Callers confirm the operation before they start the process.')]
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [Diagnostics.Process]$Process
    )

    $savedEncoding = $null
    try {
        $savedEncoding = [Console]::InputEncoding
    } catch {
        Write-Debug 'The session has no console, so standard input uses the default encoding without a preamble.'
    }
    $changed = $false
    $utf8 = [Text.UTF8Encoding]::new($false)
    if ($savedEncoding -and ($savedEncoding.CodePage -ne $utf8.CodePage -or $savedEncoding.GetPreamble().Length -gt 0)) {
        try {
            [Console]::InputEncoding = $utf8
            $changed = $true
        } catch {
            Write-Debug 'The console input encoding cannot be changed.'
        }
    }
    try {
        [void]$Process.Start()
    } finally {
        if ($changed) {
            [Console]::InputEncoding = $savedEncoding
        }
    }
}
