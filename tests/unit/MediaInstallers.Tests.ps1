BeforeAll {
    . (Join-Path -Path $PSScriptRoot -ChildPath '../UnitTestBootstrap.ps1')
}

Describe 'media installers' {
    It 'uses the expected package in <Installer>' -TestCases @(
        @{ Installer = 'Install-WUFfmpeg'; PackageId = 'Gyan.FFmpeg' }
        @{ Installer = 'Install-WUGimp'; PackageId = 'GIMP.GIMP.3' }
        @{ Installer = 'Install-WUObsStudio'; PackageId = 'OBSProject.OBSStudio' }
        @{ Installer = 'Install-WUImageMagick'; PackageId = 'ImageMagick.ImageMagick' }
        @{ Installer = 'Install-WUFoobar2000'; PackageId = 'PeterPawlowski.foobar2000' }
        @{ Installer = 'Install-WUFoobar2000EncoderPack'; PackageId = 'PeterPawlowski.foobar2000.EncoderPack' }
        @{ Installer = 'Install-WUKLiteCodecPack'; PackageId = 'CodecGuide.K-LiteCodecPack.Mega' }
        @{ Installer = 'Install-WUMpvNet'; PackageId = 'mpv.net' }
        @{ Installer = 'Install-WUExifTool'; PackageId = 'OliverBetz.ExifTool' }
    ) {
        Mock -CommandName Install-WUWingetPackage -ModuleName PSWinUtil -MockWith {}

        & $Installer -WhatIf -Confirm:$false

        Should -Invoke -CommandName Install-WUWingetPackage -ModuleName PSWinUtil -Exactly -Times 1 -ParameterFilter {
            $Id -eq $PackageId -and $WhatIf -and -not $Confirm
        }
    }
}
