# PSWinUtil がソース、配布物及びテストを分ける仕組み

[English](architecture.md) | 日本語

## ソースと配布物

`src/PSWinUtil/Public/` には、公開コマンドがあります。そのヘルプは、`docs/reference/commands/` に英語と日本語で書きます。`src/PSWinUtil/Private/` には、公開コマンドを支える内部の関数があります。

`dev.ps1 build` は、ModuleBuilder でソースを結合して `output/PSWinUtil` に配布物を作ります。配布物には、モジュールマニフェスト、スクリプトモジュール、コンパイルしたアセンブリ及び実行時のデータが含まれます。

`dev.ps1 build` は、ヘルプをカルチャーごとの PowerShell のヘルプファイル `en-US/PSWinUtil-help.xml` 及び `ja-JP/PSWinUtil-help.xml` に変換します。そのため、`Get-Help` は PowerShell の UI カルチャーに合うヘルプを選びます。

## ネイティブの相互運用

`src/PSWinUtil.Native/` は、Windows API とのコンパイル済みの相互運用を提供します。PowerShell のコマンドは、ネイティブのアクセスが必要な操作にこのアセンブリを使います。配布物を読み込むときに必要なアセンブリは、モジュールマニフェストで宣言しています。

## ビルドした配布物に対するテスト

テストは [テストガイドライン](https://github.com/yuusakuri/dev-rules/blob/main/guidelines/software/testing-guidelines.md)に従います。テストの範囲とカバレッジは、[テスト計画書](../reference/test-plan.ja.md)で定めています。

テストは、`output/PSWinUtil` に生成したマニフェストを読み込みます。振る舞いのテストは `tests/unit/` と `tests/integration/` にあります。`tests/tidy/` の tidy は、配布物、マニフェスト、アセンブリの読み込み、公開パラメーターの規約、公開コマンドのヘルプ、生成したコマンドリファレンス及びドキュメントの言語版の対応を確認します。`tests/tools/` のテストは、モジュールではなく、`dev.ps1` と `tools/` の独自の解析ルールを確認します。

外部のサービスを必要とする統合テストには `Network` タグが付いており、`dev.ps1 test-network-integration` で実行します。`dev.ps1 verify` は、ループバックの HTTP と TCP のテストを含め、それ以外のテストを実行します。

Machine の環境変数と PATH のテストには、管理者の権限が必要です。自動ログオンとキーボードレイアウトのテストは、明示的に有効にする環境変数を設定したときだけ実行します。スキップしたテストは、合格したテストとは分けて報告します。
