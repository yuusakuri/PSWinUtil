# テストモデル仕様書 PSWinUtil

[English](test-model.md) | 日本語

| 項目 | 内容 |
| --- | --- |
| 文書番号 | PSWINUTIL-TM |
| バージョン | 1.1 |
| ステータス | 原案 |
| 発行者 | PSWinUtil のメンテナー |
| 責任者 | PSWinUtil のメンテナー |

## 1 はじめに

### 1.1 範囲

[テスト計画書](test-plan.ja.md)のテストアイテムのうち、公開コマンドと開発ツールを対象とする。テストケースはテストコードに書く（[テスト計画書 5.4](test-plan.ja.md#54-テスト成果物)）。この仕様書には、テストケースを導くための機能の分類、観点及びテスト技法ごとのモデルだけを書く。

### 1.2 上位文書

上位文書は、[表1](#table-1)による。

<a id="table-1"></a>表1−上位文書

| 文書番号 | 名称 |
| --- | --- |
| PSWINUTIL-TP | [テスト計画書](test-plan.ja.md) |
| − | [コマンドリファレンス](commands.md) |

### 1.3 用語及び定義

本書で用いる用語は、[テスト計画書 1.3](test-plan.ja.md#13-用語及び定義)による。

## 2 テストの目的及び優先度

[テスト計画書 2.1](test-plan.ja.md#21-テストの目的)による。破壊的な操作、`-WhatIf` 及び外部コマンドへの引き渡しを優先する。

## 3 テストアプローチの抜粋

テスト技法及びカバレッジ基準は、[表2](#table-2)による。[テスト計画書 5.2](test-plan.ja.md#52-テスト技法及びカバレッジ基準)から、本書のテストモデルに関係する行を抜き出したものである。

<a id="table-2"></a>表2−テスト技法及びカバレッジ基準

| 対象 | テスト技法 | カバレッジ基準 |
| --- | --- | --- |
| 数値の範囲を持つパラメーター | 境界値分析 | 2値BVAの全ての境界値 |
| 入力の種類（パス、URI、名前、スコープ） | 同値分割法 | 全ての同値パーティション（無効パーティションを含む） |
| 既存の状態とパラメーターの組み合わせで処理が変わるもの | デシジョンテーブルテスト | 全てのルール |
| 状態を持つ操作 | 状態遷移テスト | 有効遷移カバレッジ 100 % |
| 変更を伴うコマンドの `-WhatIf` | 同値分割法 | 変更を伴う全てのコマンド |

## 4 テストモデル

### 4.1 テスト対象機能一覧

テスト対象機能は、[表3](#table-3)による。備考には、主なテストファイルを示す。

<a id="table-3"></a>表3−テスト対象機能一覧

| 機能ID | 機能 | 優先度 | 備考 |
| --- | --- | --- | --- |
| F01 | 環境変数と PATH | A | `integration/*EnvironmentVariable.*`、`integration/PathEnvironmentVariable.*`、`unit/PathEnvironment` |
| F02 | レジストリ設定と Windows の設定（Windows 11、IME、キーボード、自動ログオン、スタートアップ） | B | `integration/RegistrySettingCommands`、`integration/Windows11Settings`、`unit/WindowsPreferenceSettings`、`unit/GoogleJapaneseInputSettings`、`*/KeyboardRemapping`、`*/WindowsAutoLogon`、`*/StartupEntry` |
| F03 | ファイル、ディレクトリ及びアーカイブ | A | `integration/DirectoryOperations`、`integration/ArchiveExtraction`、`unit/ArchiveAndDirectory`、`integration/FileTreeContent`、`integration/ContentCommand*` |
| F04 | ダウンロード | A | `integration/HttpFileDownload`、`integration/HttpDownloadResponses`、`integration/DownloadResponseServer` |
| F05 | パッケージ、ツール及びフォントのインストール | B | `unit/WingetInstallers`、`unit/ConfiguredInstallers`、`unit/Install*`、`unit/*Installers`、`integration/UserFontResource` |
| F06 | Git | A | `integration/GitOperations` |
| F07 | Android SDK、エミュレーター及びデバイス | B | `unit/Android*`、`unit/InstallAndroid*`、`unit/NewAndroidEmulator`、`integration/NewAndroidEmulator`、`integration/AndroidScreenshot` |
| F08 | Docker と JFrog | B | `unit/DockerCommands`、`unit/DockerContainerCommands`、`integration/DockerDaemon`、`integration/DockerLogin` |
| F09 | ネットワーク、証明書及び SSH | A | `unit/NetworkSettings`、`unit/UserDataRemoval`、`integration/SshKey`、`integration/RuntimeCertificateSettings`、`integration/TcpPort` |
| F10 | USB ディスクとブートメディア | A | `unit/UsbDisk`、`unit/UsbDiskImage`、`integration/UsbDiskImageVirtualDisk` |
| F11 | Windows Update | B | `unit/WindowsUpdateCommands` |
| F12 | 共通基盤（外部コマンドの実行、引数の引用、確認、エンコーディング） | A | `integration/NativeCommand`、`unit/CommandLineArgument`、`unit/ConfirmAction`、`unit/NativeEncodingAndAndroid` |
| F13 | 開発ツール、配布物及びインストーラー | B | `tools/*`、`tidy/*`、`unit/Installer`、`integration/InstallerExecutionPolicy` |

### 4.2 テスト観点一覧

テスト観点は、[表4](#table-4)による。

<a id="table-4"></a>表4−テスト観点一覧

| 観点ID | 機能要素 | 検証アングル | テストパラメーター | 確認ポイント | 優先度 |
| --- | --- | --- | --- | --- | --- |
| V01 | 変更を伴うコマンド | 機能動作 | 通常の入力 | 実行後のファイル、レジストリ、環境変数又はフェイクの状態 | B |
| V02 | パラメーター | 入力検証 | 境界値、無効な形式、オプションに見える値 | 拒否されること、及び何も変わらないこと | B |
| V03 | 変更を伴うコマンド | プレビュー | `-WhatIf` | 状態が変わらないこと | A |
| V04 | インストールと設定 | 冪等性 | 既に適用済みの状態 | 再実行で何も変えないこと、又は指定したときだけ再インストールすること | B |
| V05 | 外部コマンドとダウンロード | 失敗時の挙動 | 終了コード、途切れた応答、チェックサムの不一致 | エラーを報告し、途中のファイルを残さないこと | B |
| V06 | 外部コマンド | 引き渡し | 空白を含むパス、記号、標準入力、同名の実行ファイル | 受け取った引数と標準入力のバイト列 | A |
| V07 | 破壊的な操作 | 安全性 | ルート、ジャンクション、自分自身を含む範囲、資格情報を含む URI | 拒否されること、及び対象外が変わらないこと | A |
| V08 | スコープとアーキテクチャ | 環境差異 | Process、User、Machine、x64、ARM64 | 指定したスコープとアーキテクチャだけが対象になること | C |

### 4.3 テストマップ

テストマップは、[表5](#table-5)による。記号は[テスト計画書 5.3](test-plan.ja.md#53-テスト観点の方針)の表15による。

<a id="table-5"></a>表5−テストマップ

| 機能ID | 機能の優先度 | V01 | V02 | V03 | V04 | V05 | V06 | V07 | V08 | 備考 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| F01 | A | A | A | A | A | B | − | B | A | 外部コマンドを使わない。 |
| F02 | B | B | A | A | B | C | − | − | C | 外部コマンドと破壊的操作を含まない。 |
| F03 | A | A | A | A | B | A | B | A | − | スコープを持たない。 |
| F04 | A | A | B | A | B | A | − | B | − | 外部コマンドを使わない。スコープを持たない。 |
| F05 | B | B | B | A | A | B | B | B | C | |
| F06 | A | A | B | A | B | B | A | A | − | スコープを持たない。 |
| F07 | B | B | A | A | A | B | A | B | − | デバイス操作はフェイク、AVD は実物で確認する。 |
| F08 | B | B | B | A | − | B | A | − | − | 冪等性と破壊的操作を含まない。 |
| F09 | A | A | A | A | B | B | B | A | − | |
| F10 | A | A | A | A | − | A | B | A | − | 実機のメディアは範囲外。仮想ディスクで確認する。 |
| F11 | B | B | B | A | B | B | − | − | − | |
| F12 | A | A | A | B | − | A | A | − | − | |
| F13 | B | A | B | B | B | B | − | − | − | |

### 4.4 機能動作確認一覧

観点 V01 の機能要件と確認内容は、各テストファイルの `Describe` と `It` に書く。`It` の名前は “〜すると〜する” 又は “〜しない” の形で、条件と結果が分かるように書く。

### 4.5 テスト技法ごとのテストモデル

テスト技法ごとのテストモデルは、[表6](#table-6)による。

<a id="table-6"></a>表6−テスト技法ごとのテストモデル

| テストモデルID | 機能ID | 観点ID | 優先度 | テスト技法 | テストモデル |
| --- | --- | --- | --- | --- | --- |
| TM-01 | F09 | V02 | A | 境界値分析（2値BVA） | IPv4 のプレフィックス長：無効 −1 以下と 33 以上、有効 0〜32。境界値 0、32、33 と代表値 1、24（`unit/NetworkSettings`）。 |
| TM-02 | F07 | V02 | A | 境界値分析（2値BVA） | `Wait-WUAndroidDevice -TimeoutSeconds`：有効 1〜86400。境界値 0、1、86400、86401（`unit/AndroidDeviceCommands`）。 |
| TM-03 | F02 | V02 | A | 境界値分析（2値BVA） | キーボードの繰り返し、ポインターの速度、ホイールのスクロール行数、自動ロックとスリープの時間の各範囲の両端とその外側（`unit/WindowsPreferenceSettings`）。 |
| TM-04 | F05、F07 | V04 | A | デシジョンテーブルテスト | 条件：インストール済みか、バージョンを指定したか。動作：省略、インストール、強制再インストール。全4ルール（`unit/AndroidDeviceCommands`、`unit/QueryAndSdkComponentCommands`）。 |
| TM-05 | F03 | V07 | A | 同値分割法 | `Clear-WUDirectory` と `Merge-WUDirectory` の対象：通常、隠し属性と読み取り専用、ジャンクション、ルート、自分自身又は内側、名前の前方が一致する兄弟（`integration/DirectoryOperations`）。 |
| TM-06 | F06 | V01 | A | 状態遷移テスト | cherry-pick と rebase：開始 → 競合 → 中断又は解決して再開 → 完了。全ての有効遷移（`integration/GitOperations`）。 |
| TM-07 | F07 | V01 | B | 状態遷移テスト | ADB サーバー：停止 → 起動 → 停止 → 再起動。全ての有効遷移（`unit/AndroidDeviceCommands`）。 |
| TM-08 | 全て | V03 | A | 同値分割法 | 変更を伴うコマンドごとに `-WhatIf` で実行し、実行前と同じ状態であること。winget を使うインストーラーは `unit/WingetInstallers` がコマンドを自動で見つけて確認する。 |
| TM-09 | F08、F06 | V06 | A | 同値分割法 | 標準入力のエンコーディング：コンソールが UTF-8（BOM あり）、UTF-8 以外のコードページ。docker.exe が受け取るバイト列が BOM のない UTF-8 であること（`integration/DockerLogin`）。Git が資格情報の削除を受け付けること（`integration/GitOperations`）。 |
| TM-10 | F13 | V01 | A | デシジョンテーブルテスト | 条件：実行ポリシーの値（未設定、Default、Restricted、AllSigned、RemoteSigned、Unrestricted、Bypass）と、それを決めるスコープ（グループポリシー、ユーザー、コンピューター、ウィンドウ）。動作：インストールの完了、新しいウィンドウでの読み込み可否、案内する警告（`unit/Installer`、`integration/InstallerExecutionPolicy`）。 |

## 5 トレーサビリティ

PSWinUtil は要求IDを付けていない。機能とテストとの対応は、4.1 のテストファイルと、テストファイルの `Describe` に書いたコマンド名で示す。

## 参考文献

| 本書の章 | 参考文献 | 概要 |
| --- | --- | --- |
| 全章 | [Dev-rules のテストモデル仕様書テンプレート](https://github.com/yuusakuri/dev-rules/blob/main/templates/documentation/test-model-specification.md) | テストモデル仕様書の章立てと記載する項目を示す。 |

## 変更履歴

| バージョン | 日付 | 変更内容 |
| --- | --- | --- |
| 1.0 | 2026-12-26 | 初版。 |
| 1.1 | 2027-01-01 | Dev-rules のテンプレートに合わせ、1.3 と3章の表を追加し、表に番号を付けた。英語版を追加。 |
