function Set-WURubyVersion {
    [CmdletBinding(SupportsShouldProcess = $true)]
    param(
        [Parameter(Mandatory = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$LiteralPath,

        [ValidateSet('Process', 'User')]
        [string[]]$Scope = @('Process', 'User')
    )

    if (-not $PSCmdlet.ShouldProcess($LiteralPath, 'Selects an installed Ruby by its directory')) {
        return
    }

    $directory = Get-Item -LiteralPath $LiteralPath -ErrorAction Stop
    $bin = Join-Path -Path $directory.FullName -ChildPath 'bin'
    if (-not $directory.PSIsContainer -or -not (Test-Path -LiteralPath (Join-Path $bin 'ruby.exe') -PathType Leaf)) {
        throw "The directory does not contain a Ruby installation: $LiteralPath"
    }
    Set-WUEnvironmentVariable -Name RUBY_HOME -Value $directory.FullName -Scope $Scope -Confirm:$false -ErrorAction Stop
    Move-WUSdkPathToFront -Path $bin -Scope $Scope
}
