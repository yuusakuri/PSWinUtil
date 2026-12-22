function Invoke-WUDockerCommand {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string[]]$ArgumentList,

        [switch]$CaptureOutput
    )

    $result = Invoke-WUNativeCommand -Command 'docker.exe' -ArgumentList $ArgumentList -CaptureOutput:$CaptureOutput -WhatIf:$false -Confirm:$false -ErrorAction Stop
    if ($CaptureOutput) {
        $result.StandardOutput
    }
}
