# PSWinUtil

[English](README.md) | 日本語

PSWinUtil は、Windows の設定と開発ツールをスクリプトから構成するための、Windows PowerShell 5.1 のコマンド群です。

次のことを行うコマンドがあります。

- Windows のインターフェース、セキュリティ、サインイン及び通知の設定を変更する。
- 環境変数、`PATH` の項目、レジストリのプロパティ、スタートアップの項目、キーの割り当て及び自動サインインを管理する。
- UTF-8 のテキストファイル、パス、URI、SSH キー、ダウンロード及び開発ツールを扱う。
- USB ディスクを修復及びフォーマットし、ISO イメージを書き込んで UEFI のブートメディアを作る。

## インストール

### 動作環境

- Windows。
- `Desktop` エディションの Windows PowerShell 5.1。

### 実行ポリシー

PSWinUtil には署名がありません。PowerShell が PSWinUtil を読み込むには、署名のないローカルのスクリプトを実行ポリシーで許可する必要があります。これは、以降の全てのインストール方法に当てはまります。最初に、Windows PowerShell で次の二つのコマンドを実行してください。

```powershell
Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass -Force
Set-ExecutionPolicy -Scope CurrentUser -ExecutionPolicy RemoteSigned -Force
```

- 一つ目のコマンドは、今のウィンドウだけに `Bypass` を適用します。設定は保存されず、ウィンドウを閉じると終わります。
- 二つ目のコマンドは、今のユーザーに `RemoteSigned` を適用し、保存します。そのため、新しいウィンドウでも PSWinUtil を読み込めます。このコマンドを実行しない場合、PSWinUtil を読み込めるのは一つ目のコマンドを実行したウィンドウだけです。

`Set-ExecutionPolicy` は 1 回の呼び出しで一つのスコープだけを受け付けるため、スコープごとにコマンドが必要です。グループポリシーが実行ポリシーを設定している場合は、どちらのコマンドでもその設定を変えられません。

### 1 行のインストーラー

Windows PowerShell で次のコマンドを実行すると、最新の安定版を今のユーザーにインストールします。

```powershell
irm https://raw.githubusercontent.com/yuusakuri/PSWinUtil/master/install.ps1 | iex
```

PSWinUtil を更新するときも、同じコマンドを実行します。インストーラーは、[GitHub のリリース](https://github.com/yuusakuri/PSWinUtil/releases)に添付したモジュールのパッケージをダウンロードし、SHA-256 のダイジェストとモジュールマニフェストを確認してから、`Documents\WindowsPowerShell\Modules` にインストールします。

最新のプレビュー版、又は `2.0.0` のような特定のバージョンをインストールするには、インストーラーにパラメーターを渡します。

```powershell
& ([scriptblock]::Create((irm https://raw.githubusercontent.com/yuusakuri/PSWinUtil/master/install.ps1))) -Prerelease
```

```powershell
& ([scriptblock]::Create((irm https://raw.githubusercontent.com/yuusakuri/PSWinUtil/master/install.ps1))) -Version 2.0.0
```

インストーラーは、どの実行ポリシーでも動作します。`irm` はインストーラーをスクリプトファイルではなく文字列として PowerShell に渡すためです。インストール後にモジュールを読み込むときはスクリプトファイルを実行するため、`Restricted` と `AllSigned` では読み込めません。`RemoteSigned` でも、インターネットからダウンロードした印の付いた署名のないファイルは実行できないため、インストーラーはインストールしたファイルのブロックを解除します。グループポリシーが実行ポリシーを設定している場合、その設定で PSWinUtil を読み込めないときは、インストーラーが警告を表示します。

### PowerShell Gallery

PSWinUtil を今のユーザーにインストールします。

```powershell
Install-Module -Name 'Microsoft.PowerShell.PSResourceGet' -Scope CurrentUser
Import-Module -Name 'Microsoft.PowerShell.PSResourceGet'
Set-PSResourceRepository -Name 'PSGallery' -Trusted
Install-PSResource -Name 'PSWinUtil' -Scope CurrentUser -Repository PSGallery
```

最新のプレビュー版を今のユーザーにインストールします。

```powershell
Install-PSResource -Name 'PSWinUtil' -Scope CurrentUser -Repository PSGallery -Prerelease
```

### リリースの ZIP

[リリース](https://github.com/yuusakuri/PSWinUtil/releases)から ZIP をダウンロードし、`Unblock-File` でブロックを解除してから展開し、同梱の `PSWinUtil.psd1` をフルパスで読み込みます。ブラウザーは ZIP にインターネットからダウンロードした印を付け、エクスプローラーで展開するとその印が中のファイルにも付きます。そのため、`Unblock-File` を実行しないと、`RemoteSigned` の実行ポリシーで展開したファイルを実行できません。

## 使い方

インストールしたモジュールを読み込み、コマンドの一覧を表示します。

```powershell
Import-Module -Name 'PSWinUtil'
Get-Command -Module 'PSWinUtil'
```

今のユーザーのプロファイルから環境変数を読み取ります。

```powershell
Get-WUEnvironmentVariable -Name 'JAVA_HOME' -Scope User
```

保存する環境変数の変更を、実行せずに確認します。

```powershell
Set-WUEnvironmentVariable -Name 'MY_TOOL_HOME' -Value 'C:\Tools' -Scope User -WhatIf
```

コマンドの全てのパラメーター、動作及び例は、`Get-Help` で表示します。ヘルプは、PowerShell の UI カルチャーに応じて日本語又は英語で表示します。

```powershell
Get-Help -Name 'Set-WUEnvironmentVariable' -Full
```

## ドキュメント

- [コマンドリファレンス](docs/reference/commands.ja.md)は、公開コマンドの一覧で、各コマンドのヘルプにリンクしています。
- [Android SDK のツールでバージョンに注意が必要な理由](docs/explanation/android-sdk.ja.md)は、Android CLI、Command-Line Tools 及び Flutter のバージョンについて説明します。
- [PSWinUtil がソース、配布物及びテストを分ける仕組み](docs/explanation/architecture.ja.md)は、ソース、ビルド、配布物及びテストの境界を説明します。
- [テスト計画書](docs/reference/test-plan.ja.md)と[テストモデル仕様書](docs/reference/test-model.ja.md)は、テストの範囲とその理由を定めます。
- [リリース手順](RELEASING.md)（英語のみ）は、バージョンの準備と公開の手順を説明します。
- [変更履歴](CHANGELOG.md)（英語のみ）は、リリース済み及び未リリースの変更を記録します。

## 貢献方法

開発の流れ、ドキュメントの規則及び検証の方法は、[Contributing](CONTRIBUTING.md)（英語のみ）を参照してください。

## ライセンス

PSWinUtil のライセンスは [Apache License 2.0](LICENSE) です。
