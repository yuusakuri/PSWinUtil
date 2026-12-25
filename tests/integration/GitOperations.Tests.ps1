BeforeAll {
    . (Join-Path -Path $PSScriptRoot -ChildPath '../TestBootstrap.ps1')

    function Invoke-TestGit {
        param(
            [Parameter(Mandatory = $true)]
            [string]$Path,

            [Parameter(Mandatory = $true, ValueFromRemainingArguments = $true)]
            [string[]]$ArgumentList
        )

        $result = Invoke-WUNativeCommand -Command git -ArgumentList (@('-C', $Path) + $ArgumentList) -CaptureOutput -ErrorAction Stop
        $result.StandardOutput.Trim()
    }

    function New-TestCommit {
        param([string]$Path, [string]$FileName, [string]$Content)

        [IO.File]::WriteAllText((Join-Path -Path $Path -ChildPath $FileName), $Content)
        Invoke-TestGit $Path add -- $FileName | Out-Null
        Invoke-TestGit $Path commit --quiet -m $Content | Out-Null
        Invoke-TestGit $Path rev-parse HEAD
    }

    function New-TestBareRepository {
        param([string]$Name)

        $path = Join-Path -Path $TestDrive -ChildPath "$Name $([guid]::NewGuid()).git"
        Invoke-WUNativeCommand -Command git -ArgumentList @('init', '--bare', '--initial-branch=main', $path) -CaptureOutput -ErrorAction Stop | Out-Null
        $path
    }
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

    It 'fetches every configured remote with All' {
        $first = New-TestBareRepository -Name 'first'
        $second = New-TestBareRepository -Name 'second'
        $commit = New-TestCommit -Path $script:Repository -FileName 'data.txt' -Content 'shared'
        foreach ($remote in @{ Name = 'first'; Path = $first }, @{ Name = 'second'; Path = $second }) {
            Invoke-TestGit $script:Repository remote add $remote.Name $remote.Path | Out-Null
            Invoke-TestGit $script:Repository push --quiet $remote.Name main | Out-Null
        }
        Invoke-TestGit $script:Repository update-ref '-d' refs/remotes/first/main | Out-Null
        Invoke-TestGit $script:Repository update-ref '-d' refs/remotes/second/main | Out-Null

        Invoke-WUGitFetch -All -Path $script:Repository

        Invoke-TestGit $script:Repository rev-parse first/main | Should -BeExactly $commit
        Invoke-TestGit $script:Repository rev-parse second/main | Should -BeExactly $commit
    }

    It 'replaces a rewritten branch on the remote but refuses when the remote moved' {
        $remote = New-TestBareRepository -Name 'origin'
        Invoke-TestGit $script:Repository remote add origin $remote | Out-Null
        New-TestCommit -Path $script:Repository -FileName 'data.txt' -Content 'first' | Out-Null
        Invoke-TestGit $script:Repository push --quiet --set-upstream origin main | Out-Null
        Invoke-TestGit $script:Repository commit --quiet --amend -m 'rewritten' | Out-Null
        $rewritten = Invoke-TestGit $script:Repository rev-parse HEAD

        Invoke-WUGitPushForceWithLease -Branch main -Path $script:Repository -Confirm:$false

        Invoke-TestGit $remote rev-parse main | Should -BeExactly $rewritten

        # Another clone pushes to the remote, so the local remote-tracking ref no longer matches it.
        $other = Join-Path -Path $TestDrive -ChildPath "other $([guid]::NewGuid())"
        Invoke-WUNativeCommand -Command git -ArgumentList @('clone', '--quiet', $remote, $other) -CaptureOutput -ErrorAction Stop | Out-Null
        Invoke-TestGit $other config user.name 'Other' | Out-Null
        Invoke-TestGit $other config user.email 'other@example.invalid' | Out-Null
        $theirs = New-TestCommit -Path $other -FileName 'theirs.txt' -Content 'theirs'
        Invoke-TestGit $other push --quiet origin main | Out-Null
        Invoke-TestGit $script:Repository commit --quiet --amend -m 'rewritten again' | Out-Null

        { Invoke-WUGitPushForceWithLease -Branch main -Path $script:Repository -Confirm:$false } | Should -Throw
        Invoke-TestGit $remote rev-parse main | Should -BeExactly $theirs
    }

    It 'checks out one selected submodule and its nested submodule with Recurse' {
        $nested = New-TestBareRepository -Name 'nested'
        $library = New-TestBareRepository -Name 'library'
        $other = New-TestBareRepository -Name 'other'
        $work = Join-Path -Path $TestDrive -ChildPath "seed $([guid]::NewGuid())"
        $fileProtocol = @('-c', 'protocol.file.allow=always')
        foreach ($item in @(
                @{ Remote = $nested; Submodule = $null }
                @{ Remote = $other; Submodule = $null }
                @{ Remote = $library; Submodule = $nested }
            )) {
            Remove-Item -LiteralPath $work -Recurse -Force -ErrorAction SilentlyContinue
            Invoke-WUNativeCommand -Command git -ArgumentList @('clone', '--quiet', $item.Remote, $work) -CaptureOutput -ErrorAction Stop 2>$null | Out-Null
            Invoke-TestGit $work config user.name 'Seed' | Out-Null
            Invoke-TestGit $work config user.email 'seed@example.invalid' | Out-Null
            if ($item.Submodule) {
                Invoke-TestGit $work @fileProtocol submodule --quiet add $item.Submodule nested | Out-Null
            }
            New-TestCommit -Path $work -FileName 'readme.txt' -Content 'seed' | Out-Null
            Invoke-TestGit $work push --quiet origin main | Out-Null
        }
        New-TestCommit -Path $script:Repository -FileName 'data.txt' -Content 'root' | Out-Null
        Invoke-TestGit $script:Repository @fileProtocol submodule --quiet add $library 'modules/library' | Out-Null
        Invoke-TestGit $script:Repository @fileProtocol submodule --quiet add $other 'modules/other' | Out-Null
        Invoke-TestGit $script:Repository commit --quiet -m 'Add submodules' | Out-Null
        $clone = Join-Path -Path $TestDrive -ChildPath "clone $([guid]::NewGuid())"
        Invoke-WUNativeCommand -Command git -ArgumentList @('clone', '--quiet', $script:Repository, $clone) -CaptureOutput -ErrorAction Stop | Out-Null
        $savedCount = $env:GIT_CONFIG_COUNT
        try {
            # Git refuses local file submodules by default since 2.38.1; the test repositories are local.
            $env:GIT_CONFIG_COUNT = '1'
            $env:GIT_CONFIG_KEY_0 = 'protocol.file.allow'
            $env:GIT_CONFIG_VALUE_0 = 'always'

            Invoke-WUGitSubmoduleUpdate -SubmodulePath 'modules/library' -Recurse -Path $clone
        } finally {
            $env:GIT_CONFIG_COUNT = $savedCount
            Remove-Item -Path Env:GIT_CONFIG_KEY_0, Env:GIT_CONFIG_VALUE_0 -ErrorAction SilentlyContinue
        }

        Join-Path -Path $clone -ChildPath 'modules/library/nested/readme.txt' | Should -Exist
        Get-ChildItem -LiteralPath (Join-Path -Path $clone -ChildPath 'modules/other') -Force | Should -BeNullOrEmpty
    }

    It 'keeps working tree changes when a hard reset runs under WhatIf' {
        New-TestCommit -Path $script:Repository -FileName 'data.txt' -Content 'committed' | Out-Null
        $path = Join-Path -Path $script:Repository -ChildPath 'data.txt'
        [IO.File]::WriteAllText($path, 'changed')

        Invoke-WUGitReset -Mode Hard -Revision HEAD -Path $script:Repository -WhatIf

        [IO.File]::ReadAllText($path) | Should -BeExactly 'changed'
    }

    It 'starts no rebase when a commit edit runs under WhatIf' {
        New-TestCommit -Path $script:Repository -FileName 'data.txt' -Content 'first' | Out-Null
        New-TestCommit -Path $script:Repository -FileName 'data.txt' -Content 'second' | Out-Null
        $head = Invoke-TestGit $script:Repository rev-parse HEAD

        Invoke-WUGitCommitEdit -Revision HEAD~1 -Path $script:Repository -WhatIf

        Join-Path -Path $script:Repository -ChildPath '.git/rebase-merge' | Should -Not -Exist
        Invoke-TestGit $script:Repository rev-parse HEAD | Should -BeExactly $head
    }

    It 'restores only the selected paths to HEAD in the index and the working tree' {
        New-TestCommit -Path $script:Repository -FileName 'data.txt' -Content 'committed' | Out-Null
        [IO.File]::WriteAllText((Join-Path -Path $script:Repository -ChildPath 'other.txt'), 'other')
        Invoke-TestGit $script:Repository add -- other.txt | Out-Null
        Invoke-TestGit $script:Repository commit --quiet -m 'other' | Out-Null
        foreach ($name in 'data.txt', 'other.txt') {
            [IO.File]::WriteAllText((Join-Path -Path $script:Repository -ChildPath $name), 'staged')
            Invoke-TestGit $script:Repository add -- $name | Out-Null
            [IO.File]::WriteAllText((Join-Path -Path $script:Repository -ChildPath $name), 'unstaged')
        }

        Invoke-WUGitCommitDiscard -ItemPath 'data.txt' -Path $script:Repository -Confirm:$false

        [IO.File]::ReadAllText((Join-Path -Path $script:Repository -ChildPath 'data.txt')) | Should -BeExactly 'committed'
        Invoke-TestGit $script:Repository status --porcelain -- data.txt | Should -BeNullOrEmpty
        [IO.File]::ReadAllText((Join-Path -Path $script:Repository -ChildPath 'other.txt')) | Should -BeExactly 'unstaged'
    }

    Context 'with a bare remote' {
        BeforeEach {
            $script:Remote = New-TestBareRepository -Name 'origin'
            Invoke-TestGit $script:Repository remote add origin $script:Remote | Out-Null
            $script:Pushed = New-TestCommit -Path $script:Repository -FileName 'data.txt' -Content 'pushed'
            Invoke-TestGit $script:Repository push --quiet --set-upstream origin main | Out-Null
        }

        It 'pushes the current branch, and pushes nothing with WhatIf' {
            $local = New-TestCommit -Path $script:Repository -FileName 'data.txt' -Content 'local'

            Invoke-WUGitPush -Path $script:Repository -WhatIf
            Invoke-TestGit $script:Remote rev-parse main | Should -BeExactly $script:Pushed

            Invoke-WUGitPush -Path $script:Repository
            Invoke-TestGit $script:Remote rev-parse main | Should -BeExactly $local
        }

        It 'resets the current branch to the remote branch and discards local commits and changes' {
            New-TestCommit -Path $script:Repository -FileName 'data.txt' -Content 'local' | Out-Null
            [IO.File]::WriteAllText((Join-Path -Path $script:Repository -ChildPath 'data.txt'), 'uncommitted')

            Invoke-WUGitResetRemote -Path $script:Repository -Confirm:$false

            Invoke-TestGit $script:Repository rev-parse HEAD | Should -BeExactly $script:Pushed
            [IO.File]::ReadAllText((Join-Path -Path $script:Repository -ChildPath 'data.txt')) | Should -BeExactly 'pushed'
        }

        It 'deletes only the selected remote branch, and deletes nothing with WhatIf' {
            Invoke-TestGit $script:Repository push --quiet origin main:review | Out-Null

            Invoke-WUGitRemoteDeleteBranch -Branch review -Path $script:Repository -WhatIf
            Invoke-TestGit $script:Remote branch --list review | Should -Not -BeNullOrEmpty

            Invoke-WUGitRemoteDeleteBranch -Branch review -Path $script:Repository -Confirm:$false
            Invoke-TestGit $script:Remote branch --list review | Should -BeNullOrEmpty
            Invoke-TestGit $script:Remote rev-parse main | Should -BeExactly $script:Pushed
        }
    }

    It 'drops only the selected stash' {
        New-TestCommit -Path $script:Repository -FileName 'data.txt' -Content 'committed' | Out-Null
        foreach ($message in 'older', 'newer') {
            [IO.File]::WriteAllText((Join-Path -Path $script:Repository -ChildPath 'data.txt'), $message)
            Invoke-TestGit $script:Repository stash push --quiet -m $message | Out-Null
        }

        Invoke-WUGitStashDrop -Path $script:Repository -WhatIf
        @((Invoke-TestGit $script:Repository stash list) -split "`n") | Should -HaveCount 2

        Invoke-WUGitStashDrop -Path $script:Repository -Confirm:$false
        Invoke-TestGit $script:Repository stash list --format=%s | Should -BeLike '*older'
    }

    Context 'credential removal' {
        BeforeEach {
            $script:CredentialStore = Join-Path -Path $TestDrive -ChildPath "credentials $([guid]::NewGuid()).txt"
            [IO.File]::WriteAllText($script:CredentialStore, "https://user:secret@git.example.test`nhttps://user:other@other.example.test`n")
            $helper = 'store --file="{0}"' -f $script:CredentialStore.Replace('\', '/')
            Invoke-TestGit $script:Repository config --local credential.helper $helper | Out-Null
        }

        It 'removes the saved credential for one HTTPS host and keeps the others' {
            Invoke-WUGitCredentialsRemove -RepositoryUri 'https://git.example.test/team/project.git' -Path $script:Repository -Confirm:$false

            $saved = [IO.File]::ReadAllText($script:CredentialStore)
            $saved | Should -Not -BeLike '*git.example.test*'
            $saved | Should -BeLike '*other.example.test*'
            Invoke-TestGit $script:Repository config --local credential.helper | Should -Not -BeNullOrEmpty
        }

        It 'also removes the local credential helper setting with RemoveHelperSetting' {
            Invoke-WUGitCredentialsRemove -RepositoryUri 'https://git.example.test/team/project.git' -Path $script:Repository -RemoveHelperSetting -Confirm:$false

            $result = Invoke-WUNativeCommand -Command git -ArgumentList @('-C', $script:Repository, 'config', '--local', '--get-all', 'credential.helper') -CaptureOutput -ContinueExitCodes 1 -ErrorAction Stop
            $result.StandardOutput | Should -BeNullOrEmpty
        }

        It 'refuses <Case> and keeps every saved credential' -ForEach @(
            @{ Case = 'a URI that is not HTTPS'; Uri = 'http://git.example.test/team/project.git' }
            @{ Case = 'a URI with user information'; Uri = 'https://user@git.example.test/team/project.git' }
            @{ Case = 'a URI with a query'; Uri = 'https://git.example.test/team/project.git?ref=main' }
            @{ Case = 'a URI with a fragment'; Uri = 'https://git.example.test/team/project.git#readme' }
        ) {
            $before = [IO.File]::ReadAllText($script:CredentialStore)

            { Invoke-WUGitCredentialsRemove -RepositoryUri $Uri -Path $script:Repository -Confirm:$false } | Should -Throw '*Specify an HTTPS repository URI*'
            [IO.File]::ReadAllText($script:CredentialStore) | Should -BeExactly $before
        }
    }
}
