function Connect-WUDockerArtifactory {
    <#
    .SYNOPSIS
    Signs in to an Artifactory Docker registry with an access token.

    .EXAMPLE
    Connect-WUDockerArtifactory -Registry 'registry.example.com' -Username 'developer' -AccessToken (Read-Host -AsSecureString)

    .DESCRIPTION
    Signs in to an Artifactory Docker registry with an access token.

    .PARAMETER Registry
    Specifies the Docker registry host and optional port.

    .PARAMETER Username
    Specifies the account or author name.

    .PARAMETER AccessToken
    Specifies the Artifactory access token as a secure string.
    #>
    [CmdletBinding(SupportsShouldProcess = $true)]
    param(
        [Parameter(Mandatory = $true)]
        [ValidatePattern('^[A-Za-z0-9][A-Za-z0-9.-]*(?::[0-9]{1,5})?$')]
        [string]$Registry,

        [Parameter(Mandatory = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$Username,

        [Parameter(Mandatory = $true)]
        [ValidateNotNull()]
        [securestring]$AccessToken
    )

    if (-not $PSCmdlet.ShouldProcess($Registry, 'Signs in to an Artifactory Docker registry with an access token')) {
        return
    }

    $application = Get-Command -Name 'docker.exe' -CommandType Application -ErrorAction Stop | Select-Object -First 1
    $arguments = @('login', '--username', $Username, '--password-stdin', '--', $Registry)
    $secret = [Runtime.InteropServices.Marshal]::SecureStringToBSTR($AccessToken)
    $process = [Diagnostics.Process]::new()
    try {
        $process.StartInfo.FileName = $application.Path
        $process.StartInfo.Arguments = ($arguments | ForEach-Object { ConvertTo-WUCommandLineArgument -Argument $_ }) -join ' '
        $process.StartInfo.UseShellExecute = $false
        $process.StartInfo.RedirectStandardInput = $true
        Start-WURedirectedInputProcess -Process $process

        try {
            for ($index = 0; $index -lt $AccessToken.Length; $index++) {
                $character = [char][Runtime.InteropServices.Marshal]::ReadInt16($secret, $index * 2)
                $process.StandardInput.Write($character)
            }
            $process.StandardInput.WriteLine()
        } finally {
            $process.StandardInput.Close()
        }
        $process.WaitForExit()
        if ($process.ExitCode -ne 0) {
            throw "Docker login exited with code $($process.ExitCode)."
        }
    } finally {
        [Runtime.InteropServices.Marshal]::ZeroFreeBSTR($secret)
        $process.Dispose()
    }
}
