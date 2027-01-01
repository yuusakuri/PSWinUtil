function Invoke-WUNativeCommand {
    [CmdletBinding(SupportsShouldProcess = $true)]
    [OutputType([PSWinUtil.NativeCommandResult])]
    param(
        [Parameter(Mandatory = $true, Position = 0)]
        [ValidateNotNullOrEmpty()]
        [string]$Command,

        [Parameter(Position = 1)]
        [AllowEmptyCollection()]
        [AllowEmptyString()]
        [string[]]$ArgumentList = @(),

        [Parameter()]
        [switch]$CaptureOutput,

        [Parameter()]
        [int[]]$ContinueExitCodes = @()

    )

    $commandInfo = $ExecutionContext.InvokeCommand.GetCommand(
        $Command,
        [System.Management.Automation.CommandTypes]::Application
    )
    if ($null -eq $commandInfo) {
        throw "Command '$Command' is not available."
    }
    $commandPath = $commandInfo.Path
    $process = [System.Diagnostics.Process]::new()
    try {
        $process.StartInfo.UseShellExecute = $false
        if ([System.IO.Path]::GetExtension($commandPath) -in '.cmd', '.bat') {
            $process.StartInfo.FileName = 'cmd.exe'
            $process.StartInfo.Arguments = New-WUCmdArgument -CommandPath $commandPath -ArgumentList $ArgumentList
        } else {
            $process.StartInfo.FileName = $commandPath
            $quotedArguments = @(
                foreach ($argument in $ArgumentList) {
                    ConvertTo-WUCommandLineArgument -Argument $argument
                }
            )
            $process.StartInfo.Arguments = $quotedArguments -join ' '
        }

        $process.StartInfo.RedirectStandardOutput = [bool]$CaptureOutput
        $process.StartInfo.RedirectStandardError = [bool]$CaptureOutput
        $commandLine = if ([string]::IsNullOrEmpty($process.StartInfo.Arguments)) {
            $process.StartInfo.FileName
        } else {
            "$($process.StartInfo.FileName) $($process.StartInfo.Arguments)"
        }
        if (-not $PSCmdlet.ShouldProcess($commandLine, 'Run native command')) {
            return
        }
        [void]$process.Start()
        if ($CaptureOutput) {
            $standardOutputTask = $process.StandardOutput.ReadToEndAsync()
            $standardErrorTask = $process.StandardError.ReadToEndAsync()
        }
        $process.WaitForExit()

        $standardOutput = $null
        $standardError = $null
        if ($CaptureOutput) {
            $standardOutput = $standardOutputTask.GetAwaiter().GetResult()
            $standardError = $standardErrorTask.GetAwaiter().GetResult()
        }

        $exitCode = $process.ExitCode
        $result = [PSWinUtil.NativeCommandResult]::new(
            ($exitCode -eq 0 -or $ContinueExitCodes -contains $exitCode),
            $exitCode,
            $standardOutput,
            $standardError
        )
        if (-not $result.Succeeded) {
            $diagnostic = [ordered]@{
                command = $Command
                exit_code = $result.ExitCode
                message = $result.Message()
            } | ConvertTo-Json -Compress
            $errorRecord = [System.Management.Automation.ErrorRecord]::new(
                [System.InvalidOperationException]::new("Command failed: $diagnostic"),
                'NativeCommandFailed',
                [System.Management.Automation.ErrorCategory]::NotSpecified,
                $result
            )
            $PSCmdlet.WriteError($errorRecord)
        }
        $result
    } finally {
        $process.Dispose()
    }
}
