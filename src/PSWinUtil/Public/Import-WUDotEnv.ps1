function Import-WUDotEnv {
    <#
    .SYNOPSIS
    Loads dotenv assignments into the current PowerShell process.

    .DESCRIPTION
    Loads dotenv assignments into the current PowerShell process.

    .PARAMETER LiteralPath
    Specifies a file system path without wildcard expansion.

    .EXAMPLE
    Import-WUDotEnv

    Loads dotenv assignments into the current PowerShell process.
    #>
    [CmdletBinding(SupportsShouldProcess = $true)]
    param(
        [ValidateNotNullOrEmpty()]
        [string]$LiteralPath = '.env'
    )

    if (-not $PSCmdlet.ShouldProcess($LiteralPath, 'Loads dotenv assignments into the current PowerShell process')) {
        return
    }

    $file = Get-Item -LiteralPath $LiteralPath -ErrorAction Stop
    $values = [ordered]@{}
    $lineNumber = 0
    foreach ($line in [IO.File]::ReadLines($file.FullName)) {
        $lineNumber++
        if ($line -match '^\s*(#|$)') {
            continue
        }
        if ($line -notmatch '^\s*(?:export\s+)?([a-zA-Z_][a-zA-Z_0-9]*)\s*=\s*(.*?)\s*$') {
            throw "Invalid dotenv assignment on line $lineNumber."
        }
        $name = $Matches[1]
        $value = $Matches[2]
        if ($value -match '^[\x22\x27]') {
            $quote = $value[0]
            if ($value -notmatch ('^' + $quote + '(.*?)' + $quote + '\s*(?:#.*)?$')) {
                throw "Invalid quoted dotenv value on line $lineNumber."
            }
            $value = $Matches[1]
            if ($quote -eq [char]34) {
                $value = $value.Replace('\n', [string][char]10).Replace('\r', [string][char]13)
            }
        } else {
            $value = ($value -split '\s+#', 2)[0].TrimEnd()
        }
        $values[$name] = $value
    }
    foreach ($name in $values.Keys) {
        Set-WUEnvironmentVariable -Name $name -Value $values[$name] -Scope Process -Confirm:$false -ErrorAction Stop
    }
}
