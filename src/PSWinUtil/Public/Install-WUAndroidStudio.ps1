function Install-WUAndroidStudio {
    <#
    .SYNOPSIS
    Installs Android Studio with Windows Package Manager.

    .DESCRIPTION
    Installs the Google.AndroidStudio package. Android SDK components and the Android virtual devices are managed separately.

    .EXAMPLE
    Install-WUAndroidStudio

    Installs Android Studio with Windows Package Manager.

    .INPUTS
    None

    .OUTPUTS
    None
    #>
    [Diagnostics.CodeAnalysis.SuppressMessageAttribute(
        'PSShouldProcess',
        '',
        Justification = 'Install-WUWingetPackage evaluates ShouldProcess for the delegated installation.'
    )]
    [CmdletBinding(SupportsShouldProcess = $true)]
    param()

    $shouldProcessParameters = Select-WUBoundParameter -BoundParameters $PSBoundParameters -Name 'WhatIf', 'Confirm'

    Install-WUWingetPackage -Id 'Google.AndroidStudio' @shouldProcessParameters
}
