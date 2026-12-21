function Get-WUAndroidSdkDirectory {
    <#
    .SYNOPSIS
    Gets the directory used by the Android SDK.
    #>
    [CmdletBinding()]
    [OutputType([IO.DirectoryInfo])]
    param()

    $directory = $env:ANDROID_HOME
    if (-not $directory) {
        $directory = $env:ANDROID_SDK_ROOT
    }
    if (-not $directory) {
        $directory = Join-Path -Path $env:LOCALAPPDATA -ChildPath 'Android\Sdk'
    }
    [IO.DirectoryInfo]::new((ConvertTo-WUFullPath -Path $directory))
}
