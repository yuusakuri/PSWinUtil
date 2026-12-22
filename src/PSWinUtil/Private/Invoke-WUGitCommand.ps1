function Invoke-WUGitCommand {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$Path,

        [Parameter(Mandatory = $true)]
        [string[]]$ArgumentList,

        [switch]$CaptureOutput,

        [int[]]$ContinueExitCodes = @()
    )

    $directory = ConvertTo-WUFullPath -Path $Path
    $arguments = @('-C', $directory, '--no-pager') + $ArgumentList
    $result = Invoke-WUNativeCommand -Command 'git' -ArgumentList $arguments -CaptureOutput:$CaptureOutput -ContinueExitCodes $ContinueExitCodes -WhatIf:$false -Confirm:$false -ErrorAction Stop
    if ($CaptureOutput) {
        $result.StandardOutput
    }
}
