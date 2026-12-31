# Android SDK のツールでバージョンに注意が必要な理由

[English](android-sdk.md) | 日本語

`Install-WUAndroidSdk` は、新しい Android CLI で Android SDK をインストールしますが、従来のツールも使えるようにします。このページでは、その理由と、注意が必要なバージョンを説明します。

## Android CLI と従来のツール

`Install-WUAndroidSdk` は、公式の Android CLI を WinGet でインストールし、`android sdk` でモジュールに必要な SDK のパッケージをインストールします。また、Android SDK Command-Line Tools のパッケージを `cmdline-tools/latest` にインストールし、`cmdline-tools\latest\bin` をユーザーとプロセスの両方の `PATH` に追加します。これにより、`android.exe` と並んで、`sdkmanager`、`avdmanager`、`lint` などの従来のツールも使えます。

## 二つのツールではパッケージ名の書き方が違います

Android CLI のパッケージ名は、スラッシュで区切ったパスです。Command-Line Tools を直接確認又はインストールするには、次のコマンドを使います。

```powershell
android sdk list 'cmdline-tools/*' --all
android sdk install 'cmdline-tools/latest'
```

従来の `sdkmanager` のパッケージ名は、`cmdline-tools;latest` のようにセミコロンで区切ります。`sdkmanager.bat` を直接実行するときは、この書き方を使ってください。

## モジュールが `android emulator` を使わない理由

Android CLI には `android emulator` コマンドの説明もありますが、Windows での実装は現在無効になっています。そのため、`Install-WUAndroidSdk` は `emulator` の SDK パッケージをインストールし、エミュレーターの操作にはモジュールの既存の PowerShell の関数を使います。Android CLI のエミュレーターのサブコマンドには依存しません。

## Command-Line Tools 23.0 と使う Flutter は 3.47.3 以降が必要です

Flutter 3.47.2 以前は Command-Line Tools 23.0 以降を認識できないため、`flutter doctor --android-licenses` でライセンスの状態を検出できません。Flutter 3.47.3 には修正が含まれています。まず Flutter を更新してください。

```powershell
flutter upgrade
```

プロジェクトで古い Flutter を使い続ける必要がある場合は、代わりに Command-Line Tools 22.0 を使います。従来のツールでは、次のコマンドでそのバージョンをインストールできます。

```powershell
sdkmanager.bat --uninstall 'cmdline-tools;*'
sdkmanager.bat --install 'cmdline-tools;22.0'
```

従来のコマンドは、バージョン付きのファイルを `cmdline-tools\22.0` にインストールします。利用するツールが従来の `cmdline-tools\latest\bin` の場所を必要とする場合は、インストール後にそのディレクトリを `latest` に移動又はコピーしてください。ほかの SDK のパッケージは引き続き Android CLI で管理します。バージョンの固定は、古い Flutter でライセンスを検出するためだけのものです。

## 参考文献

| 参考文献 | 概要 |
| --- | --- |
| [Android CLI](https://developer.android.com/tools/agents/android-cli) | Android CLI と `android sdk` コマンドを説明する。 |
| [sdkmanager](https://developer.android.com/tools/sdkmanager) | Android SDK Command-Line Tools とそのパッケージ名を説明する。 |
| [flutter/flutter#191487](https://github.com/flutter/flutter/issues/191487) | Command-Line Tools 23.0 で `flutter doctor` がライセンスの状態を検出できないことを報告する。 |
| [flutter/flutter#192133](https://github.com/flutter/flutter/pull/192133) | 修正を Flutter の stable チャンネルに取り込む。修正はタグ 3.47.3 から含まれる。 |
