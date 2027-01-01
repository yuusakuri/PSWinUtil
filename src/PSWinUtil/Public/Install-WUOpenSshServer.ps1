function Install-WUOpenSshServer {
    [CmdletBinding(SupportsShouldProcess = $true)]
    param(
        [switch]$StartService
    )

    if (-not $PSCmdlet.ShouldProcess('OpenSshServer', 'Installs the Windows OpenSSH Server optional feature')) {
        return
    }

    $name = 'OpenSSH.Server~~~~0.0.1.0'
    $feature = Get-WindowsCapability -Online -Name $name -ErrorAction Stop
    if ($feature.State -ne 'Installed') {
        Add-WindowsCapability -Online -Name $name -ErrorAction Stop | Out-Null
    }
    if ($StartService) {
        Set-Service -Name 'sshd' -StartupType Automatic -ErrorAction Stop
        Start-Service -Name 'sshd' -ErrorAction Stop
    }
}
