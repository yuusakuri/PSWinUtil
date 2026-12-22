function Update-WUSshConfig {
    <#
    .SYNOPSIS
    Updates a managed SSH client host entry.

    .DESCRIPTION
    Updates a managed SSH client host entry.

    .PARAMETER HostAlias
    Specifies one exact SSH host alias.

    .PARAMETER Option
    Specifies supported SSH client options as a hashtable.

    .PARAMETER LiteralPath
    Specifies a file system path without wildcard expansion.

    .EXAMPLE
    Update-WUSshConfig -HostAlias example -Option @{ HostName = 'example.com'; User = 'developer' }

    Updates a managed SSH client host entry.
    #>
    [CmdletBinding(SupportsShouldProcess = $true)]
    param(
        [Parameter(Mandatory = $true)]
        [ValidatePattern('^[a-zA-Z0-9][a-zA-Z0-9_.-]*$')]
        [string]$HostAlias,

        [Parameter(Mandatory = $true)]
        [ValidateNotNullOrEmpty()]
        [hashtable]$Option,

        [ValidateNotNullOrEmpty()]
        [string]$LiteralPath = (Join-Path -Path $HOME -ChildPath '.ssh\config')
    )

    if (-not $PSCmdlet.ShouldProcess("$HostAlias ($LiteralPath)", 'Updates a managed SSH client host entry')) {
        return
    }

    $allowed = @('HostName', 'User', 'Port', 'IdentityFile', 'IdentitiesOnly', 'AddKeysToAgent', 'ServerAliveInterval', 'ServerAliveCountMax')
    foreach ($key in $Option.Keys) {
        if ($key -notin $allowed -or [string]$Option[$key] -notmatch '^[^\x00-\x1f\x22]+$') {
            throw "Unsupported SSH option or value: $key"
        }
    }
    $config = ConvertTo-WUFullPath -Path $LiteralPath
    $current = if ([IO.File]::Exists($config)) { [IO.File]::ReadAllText($config) } else { '' }
    $marker = "# PSWinUtil Host $HostAlias"
    $endMarker = "# PSWinUtil End $HostAlias"
    $pattern = '(?ims)^' + [regex]::Escape($marker) + '\r?\n.*?^' + [regex]::Escape($endMarker) + '(?:\r?\n|$)'
    $existing = [regex]::Match($current, $pattern)
    $settings = [ordered]@{}
    if ($existing.Success) {
        foreach ($line in ($existing.Value | Split-WUNewLine)) {
            if ($line -match '^\s+([a-zA-Z]+)\s+(.+)$' -and $Matches[1] -in $allowed) {
                $settings[$Matches[1]] = $Matches[2].Trim([char]34)
            }
        }
    }
    foreach ($key in $Option.Keys) {
        $settings[$key] = [string]$Option[$key]
    }
    $newLines = @($marker, "Host $HostAlias")
    foreach ($key in $settings.Keys) {
        $value = $settings[$key]
        if ($key -eq 'IdentityFile') {
            $value = $value.Replace('\', '/')
        }
        $newLines += ('    ' + $key + ' "' + $value + '"')
    }
    $newLines += $endMarker
    $block = ($newLines -join [Environment]::NewLine) + [Environment]::NewLine
    $remaining = if ($existing.Success) { $current.Remove($existing.Index, $existing.Length) } else { $current }
    $firstSection = [regex]::Match($remaining, '(?im)^[ \t]*(?:Host|Match)[ \t]+')
    $preamble = if ($firstSection.Success) { $remaining.Substring(0, $firstSection.Index) } else { $remaining }
    if ($preamble -match '(?m)^[ \t]*[^# \t\r\n]') {
        $remaining = 'Host *' + [Environment]::NewLine + $remaining
    }
    $updated = $block + $remaining
    if ($updated -ceq $current) { return }

    $directory = [IO.Path]::GetDirectoryName($config)
    [void][IO.Directory]::CreateDirectory($directory)
    $temp = Join-Path -Path $directory -ChildPath ([guid]::NewGuid().ToString('N') + '.ssh')
    try {
        [IO.File]::WriteAllText($temp, $updated, [Text.UTF8Encoding]::new($false))
        if ([IO.File]::Exists($config)) {
            [IO.File]::Replace($temp, $config, [NullString]::Value)
        } else {
            [IO.File]::Move($temp, $config)
        }
    } finally {
        if ([IO.File]::Exists($temp)) { [IO.File]::Delete($temp) }
    }
}
