# テストケース仕様書 PSWinUtil

| 項目 | 内容 |
| --- | --- |
| 文書番号 | PSWINUTIL-TC |
| 版 | 1.0 |
| ステータス | 原案 |

## 1 はじめに

### 1.1 範囲

[対象リビジョン b67b3e7](https://github.com/yuusakuri/PSWinUtil/tree/b67b3e7fbdbd1e2b82dc2b017a0ec5496bb6539b) に実装されている Pester の全 915 ケースに適用する。データ駆動テストは入力の組み合わせごとに1行とし、環境条件によりスキップされるケースも含める。

### 1.2 上位文書

| 名称 | 適用内容 |
| --- | --- |
| [PSWinUtil のアーキテクチャ](../explanation/architecture.md) | テストの対象と分類 |
| [開発ガイド](../../CONTRIBUTING.md#development-commands) | テスト実行の環境と手順 |

### 1.3 用語及び定義

| 用語 | 定義 |
| --- | --- |
| データ駆動テスト | 同じテスト定義を、Pester に渡した異なる入力で実行するテスト。 |
| WhatIf | 変更を伴う操作のプレビューを要求する共通パラメーター。 |

## 2 カバレッジアイテム

テストで扱う主な対象と、確認する振る舞いは次のとおり。個別の確認条件は各テストケース表の目的と期待結果に記載する。

| テスト種別 | 主な対象 |
| --- | --- |
| 単体テスト | コマンドと内部処理の入力検証、出力、状態遷移、失敗時の挙動、外部コマンドへの引き渡し |
| 結合テスト | Windows のファイル・レジストリ・環境変数、外部コマンド、ローカルサーバーおよび公開配布サービスとの連携 |
| 契約テスト | ビルド成果物、公開ヘルプ、コマンドリファレンス、リリースおよび配布の規約 |

## 3 テストケース

| テスト種別 | ファイル数 | ケース数 |
| --- | ---: | ---: |
| [単体テスト](test-cases/unit.md) | 42 | 378 |
| [結合テスト](test-cases/integration.md) | 41 | 425 |
| [契約テスト](test-cases/contract.md) | 9 | 112 |
| 合計 | 92 | 915 |

- テストケースIDのリンク先は、該当する PowerShell テストの It 定義を示す。
- 入力欄には Pester がケースごとに渡す値を示す。コマンドに直接渡す引数は操作欄に記載する。
- 操作欄には主な操作を記載する。共通の準備、モック、後処理はリンク先の BeforeAll、BeforeEach、AfterEach などを参照する。
- 期待結果欄に複数の条件がある場合は、該当する条件をすべて満たすことを確認する。

## 4 テストプロシジャー

Machine スコープを変更するテストは管理者権限を持つ使い捨ての Windows 環境で実行する。個別の環境条件は事前条件欄を参照する。

| テストプロシジャーID | 目的 | 開始の手順 | 実行するテストケース | 終了の手順 |
| --- | --- | --- | --- | --- |
| TP-01 | Windows PowerShell 5.1 で通常のケースを確認する。 | 開発ガイドに従って依存モジュールを準備し、<code>.&#92;dev.ps1 verify</code> を実行する。 | Online タグを除くケースのうち、事前条件を満たすケース。 | Pester の後処理でテストデータを片付ける。 |
| TP-02 | 外部サービスとの連携を確認する。 | ネットワークに接続して <code>.&#92;dev.ps1 test-network-integration</code> を実行する。 | Network タグを持つネットワーク連携テスト。 | Pester の後処理で一時ファイルを片付ける。 |
| TP-03 | Android SDK と AVD の連携を確認する。 | [Android AVD ワークフロー](../../.github/workflows/android-avd.yml)の手順で SDK とシステムイメージを準備する。 | Android タグを持つケース。 | [実装](../../tests/integration/NewAndroidEmulator.Tests.ps1)の後処理でテスト用の AVD と環境設定を片付ける。 |

## 参考文献

| 名称 | 適用内容 |
| --- | --- |
| [Dev-rules のテストケース仕様書テンプレート](https://github.com/yuusakuri/dev-rules/blob/main/templates/documentation/test-case-specification.md) | 章立てとテストケース表の項目 |
| [Dev-rules のテスト文書作成ガイドライン](https://github.com/yuusakuri/dev-rules/blob/main/guidelines/documentation/test-documentation-guidelines.md#6-テストケース仕様書) | 事前条件、操作、期待結果の記載方法 |

## 変更履歴

| 版 | 日付 | 変更内容 |
| --- | --- | --- |
| 1.0 | 2026-12-22 | 実装済みテストケースの仕様を初版として記載。 |
