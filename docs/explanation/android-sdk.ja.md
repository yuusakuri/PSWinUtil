# Android SDKのツールでバージョンに注意が必要な理由

[English](android-sdk.md) | 日本語

`Install-WUAndroidSdk`は、新しいAndroid CLIでAndroid SDKをインストールしますが、従来のツールも使えるようにします。このページでは、その理由と、注意が必要なバージョンを説明します。

## Android CLIと従来のツール

`Install-WUAndroidSdk`は、公式のAndroid CLIをWinGetでインストールし、`android sdk`でモジュールに必要なSDKのパッケージをインストールします。また、Android SDK Command-Line Toolsのパッケージを`cmdline-tools/latest`にインストールし、`cmdline-tools\latest\bin`をユーザーとプロセスの両方の`PATH`に追加します。これにより、`android.exe`と並んで、`sdkmanager`、`avdmanager`、`lint`などの従来のツールも使えます。

## 二つのツールではパッケージ名の書き方が違います

Android CLIのパッケージ名は、スラッシュで区切ったパスです。Command-Line Toolsを直接確認又はインストールするには、次のコマンドを使います。

```powershell
android sdk list 'cmdline-tools/*' --all
android sdk install 'cmdline-tools/latest'
```

従来の`sdkmanager`のパッケージ名は、`cmdline-tools;latest`のようにセミコロンで区切ります。`sdkmanager.bat`を直接実行するときは、この書き方を使ってください。

## モジュールが`android emulator`を使わない理由

Android CLIには`android emulator`コマンドの説明もありますが、Windowsでの実装は現在無効になっています。そのため、`Install-WUAndroidSdk`は`emulator`のSDKパッケージをインストールし、エミュレーターの操作にはモジュールの既存のPowerShellの関数を使います。Android CLIのエミュレーターのサブコマンドには依存しません。

## Command-Line Tools 23.0と使うFlutterは3.47.3以降が必要です

Flutter 3.47.2以前はCommand-Line Tools 23.0以降を認識できないため、`flutter doctor --android-licenses`でライセンスの状態を検出できません。Flutter 3.47.3には修正が含まれています。まずFlutterを更新してください。

```powershell
flutter upgrade
```

プロジェクトで古いFlutterを使い続ける必要がある場合は、代わりにCommand-Line Tools 22.0を使います。従来のツールでは、次のコマンドでそのバージョンをインストールできます。

```powershell
sdkmanager.bat --uninstall 'cmdline-tools;*'
sdkmanager.bat --install 'cmdline-tools;22.0'
```

従来のコマンドは、バージョン付きのファイルを`cmdline-tools\22.0`にインストールします。利用するツールが従来の`cmdline-tools\latest\bin`の場所を必要とする場合は、インストール後にそのディレクトリを`latest`に移動又はコピーしてください。ほかのSDKのパッケージは引き続きAndroid CLIで管理します。バージョンの固定は、古いFlutterでライセンスを検出するためだけのものです。

## 参考文献

| 参考文献 | 概要 |
| --- | --- |
| [Android CLI](https://developer.android.com/tools/agents/android-cli) | Android CLIと`android sdk`コマンドを説明する。 |
| [sdkmanager](https://developer.android.com/tools/sdkmanager) | Android SDK Command-Line Toolsとそのパッケージ名を説明する。 |
| [flutter/flutter#191487](https://github.com/flutter/flutter/issues/191487) | Command-Line Tools 23.0で`flutter doctor`がライセンスの状態を検出できないことを報告する。 |
| [flutter/flutter#192133](https://github.com/flutter/flutter/pull/192133) | 修正をFlutterのstableチャンネルに取り込む。修正はタグ3.47.3から含まれる。 |
