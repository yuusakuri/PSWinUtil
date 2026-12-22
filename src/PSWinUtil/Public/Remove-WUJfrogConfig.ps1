function Remove-WUJfrogConfig {
    <#
    .SYNOPSIS
    Removes a specified JFrog CLI profile or all profiles.

    .DESCRIPTION
    Removes a specified JFrog CLI profile or all profiles.

    .PARAMETER ServerId
    Specifies the JFrog CLI server identifier.

    .PARAMETER All
    Selects every applicable item.

    .EXAMPLE
    Remove-WUJfrogConfig -ServerId example

    Removes a specified JFrog CLI profile or all profiles.
    #>
    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    param(
        [Parameter(Mandatory = $true, ParameterSetName = 'Id')]
        [ValidatePattern('^[a-zA-Z0-9][a-zA-Z0-9_.-]*$')]
        [string]$ServerId,

        [Parameter(Mandatory = $true, ParameterSetName = 'All')]
        [switch]$All
    )

    if (-not $PSCmdlet.ShouldProcess($(if ($All) { 'all JFrog CLI profiles' } else { $ServerId }), 'Removes a specified JFrog CLI profile or all profiles')) {
        return
    }

    $arguments = @('config', 'remove', '--quiet')
    if (-not $All) {
        $arguments += $ServerId
    }
    [void](Invoke-WUNativeCommand -Command 'jf.exe' -ArgumentList $arguments -WhatIf:$false -Confirm:$false -ErrorAction Stop)
}
