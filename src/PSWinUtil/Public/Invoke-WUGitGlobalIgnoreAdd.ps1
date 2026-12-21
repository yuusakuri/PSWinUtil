function Invoke-WUGitGlobalIgnoreAdd {
    <#
    .SYNOPSIS
    Adds patterns to the Git ignore file shared by all repositories.

    .DESCRIPTION
    Adds patterns to the Git ignore file shared by all repositories.

    .PARAMETER Pattern
    Specifies one or more Git ignore patterns.

    .PARAMETER Path
    Specifies the working directory.

    .EXAMPLE
    Invoke-WUGitGlobalIgnoreAdd -Pattern '*.local'

    Adds patterns to the Git ignore file shared by all repositories.
    #>
    [CmdletBinding(SupportsShouldProcess = $true)]
    param(
        [Parameter(Mandatory = $true)]
        [ValidatePattern('^[^\r\n]+$')]
        [string[]]$Pattern,

        [ValidateNotNullOrEmpty()]
        [string]$Path = '.'
    )

    if (-not $PSCmdlet.ShouldProcess($Path, 'Adds patterns to the Git ignore file shared by all repositories')) {
        return
    }

    $ignoreFile = (Invoke-WUGitCommand -Path $Path -ArgumentList @('config', '--global', '--includes', '--path', '--get', 'core.excludesFile') -CaptureOutput -ContinueExitCodes 1).Trim()
    if (-not $ignoreFile) {
        $configDirectory = if ($env:XDG_CONFIG_HOME) { $env:XDG_CONFIG_HOME } else { Join-Path -Path $HOME -ChildPath '.config' }
        $ignoreFile = Join-Path -Path $configDirectory -ChildPath 'git/ignore'
    }
    if (-not [IO.Path]::IsPathRooted($ignoreFile)) {
        $root = (Invoke-WUGitCommand -Path $Path -ArgumentList @('rev-parse', '--show-toplevel') -CaptureOutput).TrimEnd()
        $ignoreFile = Join-Path -Path $root -ChildPath $ignoreFile
    }
    $directory = Split-Path -Path $ignoreFile -Parent
    [void][IO.Directory]::CreateDirectory($directory)
    $existing = if ([IO.File]::Exists($ignoreFile)) { [IO.File]::ReadAllText($ignoreFile) } else { '' }
    $lines = [System.Collections.Generic.HashSet[string]]::new([StringComparer]::Ordinal)
    foreach ($line in ($existing -split '\r?\n')) {
        [void]$lines.Add($line)
    }
    $pending = @(foreach ($entry in $Pattern) {
            if ($lines.Add($entry)) { $entry }
        })
    if ($pending.Count -eq 0) {
        return
    }

    $prefix = if ($existing.Length -and -not $existing.EndsWith([string][char]10)) { [Environment]::NewLine } else { '' }
    [IO.File]::AppendAllText($ignoreFile, ($prefix + ($pending -join [Environment]::NewLine) + [Environment]::NewLine))
}
