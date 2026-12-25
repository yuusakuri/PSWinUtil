function Get-WUSevenZipCommand {
    [CmdletBinding()]
    [OutputType([string])]
    param()

    $application = Get-Command -Name '7z.exe' -CommandType Application -ErrorAction SilentlyContinue | Select-Object -First 1
    if ($application) {
        return $application.Path
    }
    foreach ($directory in @($env:ProgramFiles, [Environment]::GetEnvironmentVariable('ProgramFiles(x86)'))) {
        if (-not $directory) { continue }
        $path = Join-Path -Path $directory -ChildPath '7-Zip\7z.exe'
        if (Test-Path -LiteralPath $path -PathType Leaf) {
            return $path
        }
    }
    throw 'Install 7-Zip or put 7z.exe on PATH.'
}
