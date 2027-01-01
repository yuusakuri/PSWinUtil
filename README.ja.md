# PSWinUtil

[English](README.md) | 日本語

PSWinUtilは、Windowsの設定と開発ツールをスクリプトから構成するための、Windows PowerShell 5.1のコマンド群です。

次のことを行うコマンドがあります。

- Windowsのインターフェースの設定を変更する。
- Windowsのセキュリティの設定を変更する。
- サインインの設定を変更する。
- 通知の設定を変更する。
- 環境変数を管理する。
- `PATH`の項目を管理する。
- レジストリのプロパティを管理する。
- スタートアップの項目を管理する。
- キーの割り当てを変更する。
- 自動サインインを管理する。
- UTF-8のテキストファイルを扱う。
- パスを解決する。
- URIを組み立てる。
- SSHキーを管理する。
- ファイルをダウンロードする。
- 開発ツールをインストールする。
- USBディスクを修復する。
- USBディスクをフォーマットする。
- ISOイメージからUEFIのブートメディアを作る。

## インストール

### 実行ポリシー

PSWinUtilには署名がありません。PowerShellがPSWinUtilを読み込むには、署名のないローカルのスクリプトを実行ポリシーで許可する必要があります。最初に、Windows PowerShellで次のコマンドを実行してください。

```powershell
Set-ExecutionPolicy -Scope CurrentUser -ExecutionPolicy RemoteSigned -Force
```

このコマンドは、現在のユーザーの実行ポリシーを`RemoteSigned`にして保存します。ただし、グループポリシーが実行ポリシーを設定している場合は、このコマンドでその設定を変えられません。

### インストーラー

Windows PowerShellで次のコマンドを実行すると、最新の安定版を現在のユーザーにインストールします。

```powershell
irm https://raw.githubusercontent.com/yuusakuri/PSWinUtil/master/install.ps1 | iex
```

PSWinUtilを更新するときも、同じコマンドを実行します。インストール先は`Documents\WindowsPowerShell\Modules`です。

最新のプレビュー版をインストールします。

```powershell
& ([scriptblock]::Create((irm https://raw.githubusercontent.com/yuusakuri/PSWinUtil/master/install.ps1))) -Prerelease
```

`2.0.0`のような特定のバージョンをインストールします。

```powershell
& ([scriptblock]::Create((irm https://raw.githubusercontent.com/yuusakuri/PSWinUtil/master/install.ps1))) -Version 2.0.0
```

### PowerShell Gallery

PSWinUtilを現在のユーザーにインストールします。

```powershell
Install-Module -Name 'Microsoft.PowerShell.PSResourceGet' -Scope CurrentUser
Set-PSResourceRepository -Name 'PSGallery' -Trusted
Install-PSResource -Name 'PSWinUtil' -Scope CurrentUser -Repository PSGallery
```

最新のプレビュー版を現在のユーザーにインストールします。

```powershell
Install-PSResource -Name 'PSWinUtil' -Scope CurrentUser -Repository PSGallery -Prerelease
```

### リリースのZIP

[リリース](https://github.com/yuusakuri/PSWinUtil/releases)からZIPをダウンロードし、`Unblock-File`でブロックを解除してから展開し、同梱の`PSWinUtil.psd1`をフルパスで読み込みます。

## 使い方

PSWinUtilのコマンドの一覧を表示します。

```powershell
Get-Command -Module 'PSWinUtil'
```

例えば、次のコマンドは、現在のユーザーのPATHの末尾に`C:\Tools`を追加します。

```powershell
Add-WUPathEnvironmentVariable -Path 'C:\Tools' -Scope User
```

`Get-Help`で、コマンドの詳しいヘルプを日本語又は英語で表示します。

```powershell
Get-Help -Name 'Add-WUPathEnvironmentVariable' -Full
```

## ドキュメント

- [コマンドリファレンス](docs/reference/commands.ja.md)
- [Android SDKのツールでバージョンに注意が必要な理由](docs/explanation/android-sdk.ja.md)
- [PSWinUtilがソース、配布物及びテストを分ける仕組み](docs/explanation/architecture.ja.md)
- [テスト計画書](docs/reference/test-plan.ja.md)と[テストモデル仕様書](docs/reference/test-model.ja.md)
- [リリース手順](RELEASING.md)
- [変更履歴](CHANGELOG.md)

## 貢献方法

PSWinUtilの開発に参加するには、[Contributing](CONTRIBUTING.md)を参照してください。

## ライセンス

PSWinUtilのライセンスは[Apache License 2.0](LICENSE)です。
