function Invoke-WUGitCommitEdit {
    <#
    .SYNOPSIS
    Starts an interactive rebase paused at one selected Git commit.

    .DESCRIPTION
    Starts an interactive rebase paused at one selected Git commit.

    .PARAMETER Revision
    Specifies the Git revision.

    .PARAMETER Path
    Specifies the working directory.

    .EXAMPLE
    Invoke-WUGitCommitEdit -Revision HEAD~1

    Starts an interactive rebase paused at one selected Git commit.
    #>
    [CmdletBinding(SupportsShouldProcess = $true)]
    param(
        [Parameter(Mandatory = $true)]
        [ValidatePattern('^[^-]')]
        [string]$Revision,

        [ValidateNotNullOrEmpty()]
        [string]$Path = '.'
    )

    if (-not $PSCmdlet.ShouldProcess("$Revision ($Path)", 'Starts an interactive rebase paused at one selected Git commit')) {
        return
    }

    $directory = ConvertTo-WUFullPath -Path $Path
    $identity = Invoke-WUNativeCommand -Command 'git' -ArgumentList @('-C', $directory, 'rev-list', '--parents', '-n', '1', $Revision, '--') -CaptureOutput -WhatIf:$false -Confirm:$false -ErrorAction Stop
    $line = $identity.StandardOutput.Trim()
    if ($line -notmatch '^[0-9a-f]{40,64}(?: [0-9a-f]{40,64})?$') {
        throw 'Select a single non-merge commit.'
    }
    $parts = $line -split ' '
    $commit = $parts[0]
    [void](Invoke-WUNativeCommand -Command 'git' -ArgumentList @('-C', $directory, 'merge-base', '--is-ancestor', $commit, 'HEAD') -WhatIf:$false -Confirm:$false -ErrorAction Stop)
    $scriptPath = Join-Path -Path ([IO.Path]::GetTempPath()) -ChildPath ('git-sequence-editor-' + [guid]::NewGuid().ToString('N') + '.sh')
    $editor = @'
set -eu
commit=$1
todo=$2
tmp=$(mktemp "$todo.XXXXXX")
trap 'rm -f "$tmp"' EXIT
awk -v commit="$commit" '
    $1 == "pick" && $2 ~ /^[0-9a-f]+$/ && index(commit, $2) == 1 {
        sub(/^pick /, "edit ")
        count++
    }
    { print }
    END { if (count != 1) exit 1 }
' "$todo" > "$tmp"
cat "$tmp" > "$todo"
'@
    $originalEditor = $env:GIT_SEQUENCE_EDITOR
    try {
        [IO.File]::WriteAllText($scriptPath, ($editor -replace '\r\n', [string][char]10), [Text.UTF8Encoding]::new($false))
        $quote = [string][char]39
        $escapedPath = $scriptPath.Replace('\', '/').Replace($quote, ($quote + '\' + $quote + $quote))
        $env:GIT_SEQUENCE_EDITOR = "sh $quote$escapedPath$quote $commit"
        $upstream = if ($parts.Count -eq 1) { '--root' } else { $parts[1] }
        $arguments = @('-C', $directory, '-c', 'rebase.abbreviateCommands=false', 'rebase', '--interactive', '--rebase-merges', $upstream)
        [void](Invoke-WUNativeCommand -Command 'git' -ArgumentList $arguments -WhatIf:$false -Confirm:$false -ErrorAction Stop)
    } finally {
        $env:GIT_SEQUENCE_EDITOR = $originalEditor
        if ([IO.File]::Exists($scriptPath)) { [IO.File]::Delete($scriptPath) }
    }
}
