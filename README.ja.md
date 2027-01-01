# PSWinUtil

[English](README.md) | 日本語

PSWinUtilは、Windowsの設定と開発ツールをスクリプトから構成するための、Windows PowerShell 5.1のコマンド群です。

次のことを行うコマンドがあります。

- Windowsのインターフェース、セキュリティ、サインイン及び通知の設定を変更する。
- 環境変数、`PATH`の項目、レジストリのプロパティ、スタートアップの項目、キーの割り当て及び自動サインインを管理する。
- UTF-8のテキストファイル、パス、URI、SSHキー、ダウンロード及び開発ツールを扱う。
- USBディスクを修復及びフォーマットし、ISOイメージを書き込んでUEFIのブートメディアを作る。

## インストール

### 動作環境

- Windows PowerShell 5.1。

### 実行ポリシー

PSWinUtilには署名がありません。PowerShellがPSWinUtilを読み込むには、署名のないローカルのスクリプトを実行ポリシーで許可する必要があります。これは、以降の全てのインストール方法に当てはまります。最初に、Windows PowerShellで次のコマンドを実行してください。

```powershell
Set-ExecutionPolicy -Scope CurrentUser -ExecutionPolicy RemoteSigned -Force
```

このコマンドは、今のユーザーの実行ポリシーを`RemoteSigned`にして保存します。ただし、グループポリシーが実行ポリシーを設定している場合は、このコマンドでその設定を変えられません。

### インストーラー

Windows PowerShellで次のコマンドを実行すると、最新の安定版を今のユーザーにインストールします。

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

PSWinUtilを今のユーザーにインストールします。

```powershell
Install-Module -Name 'Microsoft.PowerShell.PSResourceGet' -Scope CurrentUser
Set-PSResourceRepository -Name 'PSGallery' -Trusted
Install-PSResource -Name 'PSWinUtil' -Scope CurrentUser -Repository PSGallery
```

最新のプレビュー版を今のユーザーにインストールします。

```powershell
Install-PSResource -Name 'PSWinUtil' -Scope CurrentUser -Repository PSGallery -Prerelease
```

### リリースのZIP

[リリース](https://github.com/yuusakuri/PSWinUtil/releases)からZIPをダウンロードし、`Unblock-File`でブロックを解除してから展開し、同梱の`PSWinUtil.psd1`をフルパスで読み込みます。

## 使い方

PSWinUtilのコマンドの一覧を表示します。モジュールは、使うときにPowerShellが自動で読み込みます。

```powershell
Get-Command -Module 'PSWinUtil'
```

例えば、次のコマンドは、今のユーザーのPATHの末尾に`C:\Tools`を追加します。

```powershell
Add-WUPathEnvironmentVariable -Path 'C:\Tools' -Scope User
```

コマンドの全てのパラメーター、動作及び例は、`Get-Help`で表示します。ヘルプは、PowerShellのUIカルチャーに応じて日本語又は英語で表示します。

```powershell
Get-Help -Name 'Add-WUPathEnvironmentVariable' -Full
```

## ドキュメント

- [コマンドリファレンス](docs/reference/commands.ja.md)
- [Android SDKのツールでバージョンに注意が必要な理由](docs/explanation/android-sdk.ja.md)
- [PSWinUtilがソース、配布物及びテストを分ける仕組み](docs/explanation/architecture.ja.md)
- [テスト計画書](docs/reference/test-plan.ja.md)と[テストモデル仕様書](docs/reference/test-model.ja.md)
- [リリース手順](RELEASING.md)（英語のみ）
- [変更履歴](CHANGELOG.md)（英語のみ）

## 貢献方法

開発の流れ、ドキュメントの規則及び検証の方法は、[Contributing](CONTRIBUTING.md)（英語のみ）を参照してください。

## ライセンス

PSWinUtilのライセンスは[Apache License 2.0](LICENSE)です。
