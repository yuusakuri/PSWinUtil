BeforeAll {
    . (Join-Path -Path $PSScriptRoot -ChildPath '../UnitTestBootstrap.ps1')
}

Describe 'utility installers' {
    It 'uses the expected package in <Installer>' -TestCases @(
        @{ Installer = 'Install-WUQmkToolbox'; PackageId = 'QMK.QMKToolbox' }
        @{ Installer = 'Install-WUWireshark'; PackageId = 'WiresharkFoundation.Wireshark' }
        @{ Installer = 'Install-WURancherDesktop'; PackageId = 'SUSE.RancherDesktop' }
        @{ Installer = 'Install-WUSystemInformer'; PackageId = 'WinsiderSS.SystemInformer' }
        @{ Installer = 'Install-WUJDownloader'; PackageId = 'AppWork.JDownloader' }
        @{ Installer = 'Install-WURevoUninstaller'; PackageId = 'RevoUninstaller.RevoUninstaller' }
        @{ Installer = 'Install-WUMediaCreationTool'; PackageId = 'Microsoft.MediaCreationTool' }
        @{ Installer = 'Install-WU7Zip'; PackageId = '7zip.7zip' }
        @{ Installer = 'Install-WUWinScp'; PackageId = 'WinSCP.WinSCP' }
        @{ Installer = 'Install-WUAria2'; PackageId = 'aria2.aria2' }
        @{ Installer = 'Install-WUWinRar'; PackageId = 'RARLab.WinRAR' }
        @{ Installer = 'Install-WUUeli'; PackageId = 'OliverSchwendener.ueli' }
        @{ Installer = 'Install-WUCopyQ'; PackageId = 'hluk.CopyQ' }
        @{ Installer = 'Install-WUQBittorrent'; PackageId = 'qBittorrent.qBittorrent' }
        @{ Installer = 'Install-WUEverything'; PackageId = 'voidtools.Everything' }
        @{ Installer = 'Install-WUEverythingCli'; PackageId = 'voidtools.Everything.Cli' }
        @{ Installer = 'Install-WUHwInfo'; PackageId = 'REALiX.HWiNFO' }
        @{ Installer = 'Install-WUCrystalDiskInfo'; PackageId = 'CrystalDewWorld.CrystalDiskInfo' }
        @{ Installer = 'Install-WUCrystalDiskMark'; PackageId = 'CrystalDewWorld.CrystalDiskMark' }
        @{ Installer = 'Install-WUAutoruns'; PackageId = 'Microsoft.Sysinternals.Autoruns' }
        @{ Installer = 'Install-WURufus'; PackageId = 'Rufus.Rufus' }
        @{ Installer = 'Install-WUSpacedrive'; PackageId = 'spacedrive.Spacedrive' }
        @{ Installer = 'Install-WUNordVpn'; PackageId = 'NordSecurity.NordVPN' }
        @{ Installer = 'Install-WUExpressVpn'; PackageId = 'ExpressVPN.ExpressVPN' }
    ) {
        Mock -CommandName Install-WUWingetPackage -ModuleName PSWinUtil -MockWith {}

        & $Installer -WhatIf -Confirm:$false

        Should -Invoke -CommandName Install-WUWingetPackage -ModuleName PSWinUtil -Exactly -Times 1 -ParameterFilter {
            $Id -eq $PackageId -and $WhatIf -and -not $Confirm
        }
    }
}
