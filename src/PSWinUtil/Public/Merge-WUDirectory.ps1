function Merge-WUDirectory {
    [CmdletBinding(SupportsShouldProcess = $true)]
    param(
        [Parameter(Mandatory = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$Source,

        [Parameter(Mandatory = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$Destination,

        [switch]$Overwrite
    )

    if (-not $PSCmdlet.ShouldProcess($Destination, 'Copies a directory tree into a destination directory')) {
        return
    }

    $sourcePath = (Get-Item -LiteralPath $Source -ErrorAction Stop).FullName
    $destinationPath = ConvertTo-WUFullPath -Path $Destination
    $sourceRoot = $sourcePath.TrimEnd([char[]]@('/', '\'))
    $destinationRoot = $destinationPath.TrimEnd([char[]]@('/', '\'))
    $comparison = [StringComparison]::OrdinalIgnoreCase
    if ($destinationRoot.Equals($sourceRoot, $comparison) -or $destinationRoot.StartsWith(($sourceRoot + [IO.Path]::DirectorySeparatorChar), $comparison)) {
        throw 'The destination must be outside the source directory.'
    }
    if (-not (Test-Path -LiteralPath $sourcePath -PathType Container)) {
        throw 'Specify a source directory.'
    }
    $arguments = @($sourcePath, $destinationPath, '/E', '/XJ', '/R:1', '/W:1')
    if (-not $Overwrite) {
        $arguments += @('/XC', '/XN', '/XO')
    }
    [void](Invoke-WUNativeCommand -Command 'robocopy.exe' -ArgumentList $arguments -ContinueExitCodes (1..7) -WhatIf:$false -Confirm:$false -ErrorAction Stop)
}
