BeforeAll {
    . (Join-Path -Path $PSScriptRoot -ChildPath '../UnitTestBootstrap.ps1')
}

Describe 'Git operations in a temporary repository' {
    BeforeEach {
        $script:SavedGitConfig = $env:GIT_CONFIG_GLOBAL
        $script:SavedGitConfigNoSystem = $env:GIT_CONFIG_NOSYSTEM
        $script:SavedGitConfigCount = $env:GIT_CONFIG_COUNT
        $script:SavedGitConfigParameters = $env:GIT_CONFIG_PARAMETERS
        $env:GIT_CONFIG_GLOBAL = Join-Path -Path $TestDrive -ChildPath "$([guid]::NewGuid()).gitconfig"
        $env:GIT_CONFIG_NOSYSTEM = '1'
        $env:GIT_CONFIG_COUNT = '0'
        $env:GIT_CONFIG_PARAMETERS = $null
        $script:Repository = Join-Path -Path $TestDrive -ChildPath "working copy $([guid]::NewGuid())"
        New-Item -Path $script:Repository -ItemType Directory | Out-Null
        Invoke-WUNativeCommand -Command git -ArgumentList @(
            '-C', $script:Repository, 'init', '--initial-branch=main'
        ) -CaptureOutput -ErrorAction Stop | Out-Null
        Invoke-WUNativeCommand -Command git -ArgumentList @(
            '-C', $script:Repository, 'config', 'user.name', 'PSWinUtil Test'
        ) -CaptureOutput -ErrorAction Stop | Out-Null
        Invoke-WUNativeCommand -Command git -ArgumentList @(
            '-C', $script:Repository, 'config', 'user.email', 'test@example.invalid'
        ) -CaptureOutput -ErrorAction Stop | Out-Null
    }

    AfterEach {
        $env:GIT_CONFIG_GLOBAL = $script:SavedGitConfig
        $env:GIT_CONFIG_NOSYSTEM = $script:SavedGitConfigNoSystem
        $env:GIT_CONFIG_COUNT = $script:SavedGitConfigCount
        $env:GIT_CONFIG_PARAMETERS = $script:SavedGitConfigParameters
    }

    It 'creates a commit and returns the branch name with an identically named tag' {
        $fileName = 'file with spaces.txt'
        [IO.File]::WriteAllText((Join-Path $script:Repository $fileName), 'example')
        Invoke-WUNativeCommand -Command git -ArgumentList @(
            '-C', $script:Repository, 'add', '--', $fileName
        ) -CaptureOutput -ErrorAction Stop | Out-Null
        Invoke-WUGitCommitCreate -Path $script:Repository -Message 'Add a file'
        Invoke-WUNativeCommand -Command git -ArgumentList @(
            '-C', $script:Repository, 'tag', 'main'
        ) -CaptureOutput -ErrorAction Stop | Out-Null

        Invoke-WUGitBranchCurrent -Path $script:Repository | Should -BeExactly 'main'
        Invoke-WUGitDiffFiles -Latest -Path $script:Repository | Should -BeExactly $fileName
        Invoke-WUGitBranchCreate -Branch review -Path $script:Repository -WhatIf
        @(Invoke-WUGitBranchList -Path $script:Repository) | Should -Not -Contain 'review'
        Invoke-WUGitBranchCreate -Branch review -Path $script:Repository
        @(Invoke-WUGitBranchList -Path $script:Repository) | Should -Contain 'review'
    }

    It 'pauses a real interactive rebase despite inherited editor and abbreviation settings' {
        foreach ($value in 'first', 'second') {
            [IO.File]::WriteAllText((Join-Path $script:Repository 'data.txt'), $value)
            Invoke-WUNativeCommand -Command git -ArgumentList @(
                '-C', $script:Repository, 'add', '--', 'data.txt'
            ) -CaptureOutput -ErrorAction Stop | Out-Null
            Invoke-WUGitCommitCreate -Path $script:Repository -Message $value
        }
        Invoke-WUNativeCommand -Command git -ArgumentList @(
            '-C', $script:Repository, 'config', 'rebase.abbreviateCommands', 'true'
        ) -CaptureOutput -ErrorAction Stop | Out-Null
        $original = Invoke-WUNativeCommand -Command git -ArgumentList @(
            '-C', $script:Repository, 'rev-parse', 'HEAD~1'
        ) -CaptureOutput -ErrorAction Stop
        $editor = $env:GIT_SEQUENCE_EDITOR
        try {
            $env:GIT_SEQUENCE_EDITOR = ':'
            Invoke-WUGitCommitEdit -Revision HEAD~1 -Path $script:Repository

            $paused = Invoke-WUNativeCommand -Command git -ArgumentList @(
                '-C', $script:Repository, 'rev-parse', 'REBASE_HEAD'
            ) -CaptureOutput -ErrorAction Stop
            $paused.StandardOutput.Trim() | Should -BeExactly $original.StandardOutput.Trim()
            $env:GIT_SEQUENCE_EDITOR | Should -BeExactly ':'
        } finally {
            $env:GIT_SEQUENCE_EDITOR = $editor
            if (Test-Path -LiteralPath (Join-Path $script:Repository '.git/rebase-merge')) {
                Invoke-WUNativeCommand -Command git -ArgumentList @(
                    '-C', $script:Repository, 'rebase', '--abort'
                ) -CaptureOutput -ErrorAction Stop | Out-Null
            }
        }
    }

    It 'writes a relative exclusions file at the repository root when invoked from a subdirectory' {
        $ignoreFile = 'project ignores.txt'
        $subdirectory = Join-Path -Path $script:Repository -ChildPath 'src'
        New-Item -Path $subdirectory -ItemType Directory | Out-Null
        Invoke-WUNativeCommand -Command git -ArgumentList @(
            'config', '--global', 'core.excludesFile', $ignoreFile
        ) -CaptureOutput -ErrorAction Stop | Out-Null

        Invoke-WUGitGlobalIgnoreAdd -Path $subdirectory -Pattern '*.local'
        Invoke-WUGitGlobalIgnoreAdd -Path $subdirectory -Pattern '*.local'

        Get-Content -LiteralPath (Join-Path $script:Repository $ignoreFile) | Should -BeExactly '*.local'
        $result = Invoke-WUNativeCommand -Command git -ArgumentList @(
            '-C', $script:Repository, 'check-ignore', '--', 'example.local'
        ) -CaptureOutput -ErrorAction Stop
        $result.StandardOutput.Trim() | Should -BeExactly 'example.local'
    }
}
