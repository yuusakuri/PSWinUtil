# コマンドリファレンス

[English](commands.md) | 日本語

次の表に、公開コマンドを示します。コマンド名から各コマンドのヘルプを開けます。`Get-Help` は、PowerShell の UI カルチャーに応じて同じヘルプを日本語又は英語で表示します。その他のカルチャーでは英語で表示します。

| コマンド | 概要 |
| --- | --- |
| [`Add-Content`](commands/Add-Content.ja.md) | 既定で BOM なしの UTF-8 及び LF を使ってコンテンツを追加する。 |
| [`Add-WUPathEnvironmentVariable`](commands/Add-WUPathEnvironmentVariable.ja.md) | PATH 環境変数にパスを追加する。 |
| [`Add-WUSshKey`](commands/Add-WUSshKey.ja.md) | 既存の秘密鍵を SSH エージェントに追加する。 |
| [`Assert-WUCommand`](commands/Assert-WUCommand.ja.md) | 指定した名前のコマンドが PATH にない場合に例外をスローする。 |
| [`Assert-WUPSScript`](commands/Assert-WUPSScript.ja.md) | PowerShell スクリプトに構文エラーがある場合に例外をスローする。 |
| [`Assert-WUPathProperty`](commands/Assert-WUPathProperty.ja.md) | 解決した PowerShell のパスが、存在及び項目の種類の要件を満たすかを検証する。 |
| [`Clear-WUAndroidLog`](commands/Clear-WUAndroidLog.ja.md) | Android デバイスのログバッファーを消去する。 |
| [`Clear-WUDirectory`](commands/Clear-WUDirectory.ja.md) | ディレクトリの内容を削除する。 |
| [`Compare-WUDirectory`](commands/Compare-WUDirectory.ja.md) | 二つのディレクトリのファイルの相対パス及び内容を比較する。 |
| [`Compare-WUPath`](commands/Compare-WUPath.ja.md) | PATH 環境変数の二つの項目を比較する。 |
| [`Confirm-WUAction`](commands/Confirm-WUAction.ja.md) | はい又はいいえの回答を求め、回答がはいかどうかを返す。 |
| [`Connect-WUDockerArtifactory`](commands/Connect-WUDockerArtifactory.ja.md) | アクセストークンを使って Artifactory の Docker レジストリにサインインする。 |
| [`Convert-WUUri`](commands/Convert-WUUri.ja.md) | 選択した構成要素を取り除いて URI を変換する。 |
| [`ConvertTo-WUCmdArgument`](commands/ConvertTo-WUCmdArgument.ja.md) | Windows のバッチコマンドに渡す、サポートされている引数の値を引用符で囲む。 |
| [`ConvertTo-WUCommandLineArgument`](commands/ConvertTo-WUCommandLineArgument.ja.md) | Windows の実行可能ファイルのコマンドラインに渡す引数を引用符で囲む。 |
| [`ConvertTo-WUFullPath`](commands/ConvertTo-WUFullPath.ja.md) | ファイルシステムのパスを完全修飾パスに変換する。 |
| [`ConvertTo-WUNativeCommandArgument`](commands/ConvertTo-WUNativeCommandArgument.ja.md) | ネイティブコマンドの引数の値を変換する。 |
| [`ConvertTo-WUPSStringLiteral`](commands/ConvertTo-WUPSStringLiteral.ja.md) | 文字列を PowerShell の文字列リテラルに変換する。 |
| [`Copy-WUAndroidFileFromDevice`](commands/Copy-WUAndroidFileFromDevice.ja.md) | Android デバイスからファイルをコピーする。 |
| [`Copy-WUAndroidFileToDevice`](commands/Copy-WUAndroidFileToDevice.ja.md) | Android デバイスにファイルをコピーする。 |
| [`Copy-WUDockerFileFromContainer`](commands/Copy-WUDockerFileFromContainer.ja.md) | Docker コンテナーからファイルをコピーする。 |
| [`Copy-WUDockerFileToContainer`](commands/Copy-WUDockerFileToContainer.ja.md) | Docker コンテナーにファイルをコピーする。 |
| [`Disable-WUAppLaunchTracking`](commands/Disable-WUAppLaunchTracking.ja.md) | アプリの起動の追跡を無効にする。 |
| [`Disable-WUAppSuggestions`](commands/Disable-WUAppSuggestions.ja.md) | アプリの提案を無効にする。 |
| [`Disable-WUAutomaticLock`](commands/Disable-WUAutomaticLock.ja.md) | ユーザーが操作しない状態が続いた後の自動ロックを無効にする。 |
| [`Disable-WUAutomaticUpdate`](commands/Disable-WUAutomaticUpdate.ja.md) | ダウンロードの前に通知するように Windows Update を構成する。 |
| [`Disable-WUClassicContextMenu`](commands/Disable-WUClassicContextMenu.ja.md) | Windows 11 のエクスプローラーの従来のコンテキストメニューを無効にする。 |
| [`Disable-WUCommandOverride`](commands/Disable-WUCommandOverride.ja.md) | コマンドの上書きを無効にする。 |
| [`Disable-WUDarkMode`](commands/Disable-WUDarkMode.ja.md) | ダークモードを無効にする。 |
| [`Disable-WUDeviceSetupSuggestions`](commands/Disable-WUDeviceSetupSuggestions.ja.md) | デバイスのセットアップの提案を無効にする。 |
| [`Disable-WUEdgeFirstRunExperience`](commands/Disable-WUEdgeFirstRunExperience.ja.md) | Microsoft Edge の初回実行エクスペリエンスを無効にする。 |
| [`Disable-WUFileHistory`](commands/Disable-WUFileHistory.ja.md) | ファイル履歴を無効にする。 |
| [`Disable-WULockScreen`](commands/Disable-WULockScreen.ja.md) | ロック画面を無効にする。 |
| [`Disable-WULockWorkstation`](commands/Disable-WULockWorkstation.ja.md) | ワークステーションのロックを無効にする。 |
| [`Disable-WULongPaths`](commands/Disable-WULongPaths.ja.md) | Windows の長いパスを無効にする。 |
| [`Disable-WURequireSignInOnWakeup`](commands/Disable-WURequireSignInOnWakeup.ja.md) | スリープ解除後のサインインを無効にする。 |
| [`Disable-WUSaveZoneInformation`](commands/Disable-WUSaveZoneInformation.ja.md) | ダウンロードしたファイルのゾーン情報を無効にする。 |
| [`Disable-WUSleep`](commands/Disable-WUSleep.ja.md) | 選択した電源での自動スリープを無効にする。 |
| [`Disable-WUSmartScreenInShell`](commands/Disable-WUSmartScreenInShell.ja.md) | Windows シェルの SmartScreen を無効にする。 |
| [`Disable-WUUac`](commands/Disable-WUUac.ja.md) | ユーザーアカウント制御を無効にする。 |
| [`Disable-WUWebsiteAccessToLanguageList`](commands/Disable-WUWebsiteAccessToLanguageList.ja.md) | Web サイトによる言語リストへのアクセスを無効にする。 |
| [`Disable-WUWidgets`](commands/Disable-WUWidgets.ja.md) | Windows ウィジェットを無効にする。 |
| [`Disable-WUWindowsAutoLogon`](commands/Disable-WUWindowsAutoLogon.ja.md) | Windows の自動ログオンを無効にする。 |
| [`Disable-WUWindowsHelloForBusiness`](commands/Disable-WUWindowsHelloForBusiness.ja.md) | Windows Hello for Business を無効にする。 |
| [`Disable-WUWindowsMediaPlayerFirstUseDialogBoxes`](commands/Disable-WUWindowsMediaPlayerFirstUseDialogBoxes.ja.md) | Windows Media Player の初回使用時のダイアログボックスを無効にする。 |
| [`Disable-WUWindowsSecurityAllNotifications`](commands/Disable-WUWindowsSecurityAllNotifications.ja.md) | Windows セキュリティの全ての通知を無効にする。 |
| [`Disable-WUWindowsSecurityNonCriticalNotifications`](commands/Disable-WUWindowsSecurityNonCriticalNotifications.ja.md) | Windows セキュリティの重要でない通知を無効にする。 |
| [`Edit-WUSshKey`](commands/Edit-WUSshKey.ja.md) | SSH キーのパスフレーズ又はコメントを変更する。 |
| [`Enable-WUAppLaunchTracking`](commands/Enable-WUAppLaunchTracking.ja.md) | アプリの起動の追跡を有効にする。 |
| [`Enable-WUAppSuggestions`](commands/Enable-WUAppSuggestions.ja.md) | アプリの提案を有効にする。 |
| [`Enable-WUAutomaticLock`](commands/Enable-WUAutomaticLock.ja.md) | ユーザーが操作しない状態が続いた後の自動ロックを有効にする。 |
| [`Enable-WUAutomaticUpdate`](commands/Enable-WUAutomaticUpdate.ja.md) | Windows Update の定期的なインストールを有効にする。 |
| [`Enable-WUClassicContextMenu`](commands/Enable-WUClassicContextMenu.ja.md) | Windows 11 のエクスプローラーの従来のコンテキストメニューを有効にする。 |
| [`Enable-WUCommandOverride`](commands/Enable-WUCommandOverride.ja.md) | コマンドの上書きを有効にする。 |
| [`Enable-WUDarkMode`](commands/Enable-WUDarkMode.ja.md) | ダークモードを有効にする。 |
| [`Enable-WUDeviceSetupSuggestions`](commands/Enable-WUDeviceSetupSuggestions.ja.md) | デバイスのセットアップの提案を有効にする。 |
| [`Enable-WUEdgeFirstRunExperience`](commands/Enable-WUEdgeFirstRunExperience.ja.md) | Microsoft Edge の初回実行エクスペリエンスを有効にする。 |
| [`Enable-WUFileHistory`](commands/Enable-WUFileHistory.ja.md) | ファイル履歴を有効にする。 |
| [`Enable-WUGoogleJapaneseInput`](commands/Enable-WUGoogleJapaneseInput.ja.md) | 現在のユーザーに Google 日本語入力を追加する。 |
| [`Enable-WULockScreen`](commands/Enable-WULockScreen.ja.md) | ロック画面を有効にする。 |
| [`Enable-WULockWorkstation`](commands/Enable-WULockWorkstation.ja.md) | ワークステーションのロックを有効にする。 |
| [`Enable-WULongPaths`](commands/Enable-WULongPaths.ja.md) | Windows の長いパスを有効にする。 |
| [`Enable-WUNodeCorepack`](commands/Enable-WUNodeCorepack.ja.md) | Node.js の Corepack によるパッケージマネージャーの shim を有効にする。 |
| [`Enable-WURequireSignInOnWakeup`](commands/Enable-WURequireSignInOnWakeup.ja.md) | スリープ解除後のサインインを有効にする。 |
| [`Enable-WUSaveZoneInformation`](commands/Enable-WUSaveZoneInformation.ja.md) | ダウンロードしたファイルのゾーン情報を有効にする。 |
| [`Enable-WUSleep`](commands/Enable-WUSleep.ja.md) | 選択した電源での自動スリープを有効にする。 |
| [`Enable-WUSmartScreenInShell`](commands/Enable-WUSmartScreenInShell.ja.md) | Windows シェルの SmartScreen を有効にする。 |
| [`Enable-WUSshAutoAddKey`](commands/Enable-WUSshAutoAddKey.ja.md) | 認証鍵を使うときに実行中のエージェントへ追加するように、OpenSSH を構成する。 |
| [`Enable-WUUac`](commands/Enable-WUUac.ja.md) | ユーザーアカウント制御を有効にする。 |
| [`Enable-WUWebsiteAccessToLanguageList`](commands/Enable-WUWebsiteAccessToLanguageList.ja.md) | Web サイトによる言語リストへのアクセスを有効にする。 |
| [`Enable-WUWidgets`](commands/Enable-WUWidgets.ja.md) | Windows ウィジェットを有効にする。 |
| [`Enable-WUWindowsAutoLogon`](commands/Enable-WUWindowsAutoLogon.ja.md) | Windows の自動ログオンを有効にする。 |
| [`Enable-WUWindowsHelloForBusiness`](commands/Enable-WUWindowsHelloForBusiness.ja.md) | Windows Hello for Business を有効にする。 |
| [`Enable-WUWindowsMediaPlayerFirstUseDialogBoxes`](commands/Enable-WUWindowsMediaPlayerFirstUseDialogBoxes.ja.md) | Windows Media Player の初回使用時のダイアログボックスを有効にする。 |
| [`Enable-WUWindowsSecurityAllNotifications`](commands/Enable-WUWindowsSecurityAllNotifications.ja.md) | Windows セキュリティの全ての通知を有効にする。 |
| [`Enable-WUWindowsSecurityNonCriticalNotifications`](commands/Enable-WUWindowsSecurityNonCriticalNotifications.ja.md) | Windows セキュリティの重要でない通知を有効にする。 |
| [`Enter-WUDockerContainer`](commands/Enter-WUDockerContainer.ja.md) | Docker コンテナーで対話型のコマンドを実行する。 |
| [`Expand-WUArchive`](commands/Expand-WUArchive.ja.md) | アーカイブ又はその中の選択したエントリーを展開する。 |
| [`Export-WUChromeBookmark`](commands/Export-WUChromeBookmark.ja.md) | プロファイルディレクトリから Chrome のブックマークをエクスポートする。 |
| [`Export-WUChromePreference`](commands/Export-WUChromePreference.ja.md) | プロファイルディレクトリから Chrome の設定をエクスポートする。 |
| [`Export-WUChromeUserData`](commands/Export-WUChromeUserData.ja.md) | 一致する Chrome のプロファイルのブックマーク及び設定をエクスポートする。 |
| [`Find-WUChromeProfile`](commands/Find-WUChromeProfile.ja.md) | 記録されているメールアドレスが一致する Chrome のプロファイルを探す。 |
| [`Format-WUUsbDisk`](commands/Format-WUUsbDisk.ja.md) | USB ディスクを消去し、一つのボリュームとしてフォーマットする。 |
| [`Get-Content`](commands/Get-Content.ja.md) | 既定のファイルエンコーディングを UTF-8 としてコンテンツを取得する。 |
| [`Get-SystemArchitecture`](commands/Get-SystemArchitecture.ja.md) | Windows のシステムアーキテクチャを取得する。 |
| [`Get-WUAndroidBuildToolVersion`](commands/Get-WUAndroidBuildToolVersion.ja.md) | Android SDK Build Tools の安定版のバージョンを一覧表示する。 |
| [`Get-WUAndroidDevice`](commands/Get-WUAndroidDevice.ja.md) | 仮想デバイスの作成に使える Android のハードウェアプロファイルの ID を取得する。 |
| [`Get-WUAndroidDeviceScreenshot`](commands/Get-WUAndroidDeviceScreenshot.ja.md) | Android デバイスから PNG のスクリーンショットを保存する。 |
| [`Get-WUAndroidEmulator`](commands/Get-WUAndroidEmulator.ja.md) | エミュレーターで起動できる Android 仮想デバイスの名前を一覧表示する。 |
| [`Get-WUAndroidEmulatorPort`](commands/Get-WUAndroidEmulatorPort.ja.md) | 利用可能な Android エミュレーターのコンソールポートを取得する。 |
| [`Get-WUAndroidLog`](commands/Get-WUAndroidLog.ja.md) | Android デバイスのログバッファーを読み取る。 |
| [`Get-WUAndroidSdkDirectory`](commands/Get-WUAndroidSdkDirectory.ja.md) | Android SDK が使うディレクトリを取得する。 |
| [`Get-WUAndroidSdkPlatformVersion`](commands/Get-WUAndroidSdkPlatformVersion.ja.md) | Android SDK Platform の安定版のバージョンを一覧表示する。 |
| [`Get-WUAndroidSystemImage`](commands/Get-WUAndroidSystemImage.ja.md) | 利用可能な Android のシステムイメージのパッケージを取得する。 |
| [`Get-WUChromeProfileEmail`](commands/Get-WUChromeProfileEmail.ja.md) | Chrome のプロファイルに記録されているメールアドレスを取得する。 |
| [`Get-WUDockerContainer`](commands/Get-WUDockerContainer.ja.md) | アクティブな Docker コンテキストのコンテナーを一覧表示する。 |
| [`Get-WUEnvironmentVariable`](commands/Get-WUEnvironmentVariable.ja.md) | Process、User 又は Machine のスコープから環境変数の値を読み取る。 |
| [`Get-WUFileTreeWithContent`](commands/Get-WUFileTreeWithContent.ja.md) | ファイルツリーを一覧表示し、各ファイルの UTF-8 のテキストの内容を読み取る。 |
| [`Get-WUFlutterSdkUrl`](commands/Get-WUFlutterSdkUrl.ja.md) | Windows 用の Flutter SDK のダウンロード URL を取得する。 |
| [`Get-WUFlutterSdkVersion`](commands/Get-WUFlutterSdkVersion.ja.md) | Windows 用の Flutter SDK のバージョンを一覧表示する。 |
| [`Get-WUGoVersion`](commands/Get-WUGoVersion.ja.md) | インストールできる Go のバージョンを一覧表示する。 |
| [`Get-WUHostName`](commands/Get-WUHostName.ja.md) | Windows のコンピューター名を取得する。 |
| [`Get-WUJdkVersion`](commands/Get-WUJdkVersion.ja.md) | インストールできる Eclipse Temurin JDK のバージョンを一覧表示する。 |
| [`Get-WUJfrogConfig`](commands/Get-WUJfrogConfig.ja.md) | JFrog CLI から接続プロファイルを取得する。 |
| [`Get-WUKeyboardRemapping`](commands/Get-WUKeyboardRemapping.ja.md) | 構成されている Windows のキーボードのスキャンコードの割り当てを読み取る。 |
| [`Get-WUMicrosoftAccount`](commands/Get-WUMicrosoftAccount.ja.md) | Windows に登録されている Microsoft アカウントの ID を一覧表示する。 |
| [`Get-WUNodeJsVersion`](commands/Get-WUNodeJsVersion.ja.md) | インストールできる Node.js LTS のバージョンを一覧表示する。 |
| [`Get-WUPublicIPAddress`](commands/Get-WUPublicIPAddress.ja.md) | 選択したインターネット上のエンドポイントから見たパブリック IP アドレスを取得する。 |
| [`Get-WURegistryProperty`](commands/Get-WURegistryProperty.ja.md) | 名前付きのレジストリ値及びそのレジストリのデータ型を読み取る。 |
| [`Get-WURegistrySetting`](commands/Get-WURegistrySetting.ja.md) | Windows のレジストリ設定の状態を取得する。 |
| [`Get-WURubyVersion`](commands/Get-WURubyVersion.ja.md) | インストールできる RubyInstaller with Devkit のバージョンを一覧表示する。 |
| [`Get-WURustVersion`](commands/Get-WURustVersion.ja.md) | Rust コンパイラーの安定版のバージョンを一覧表示する。 |
| [`Get-WUSshPrivateKeyFile`](commands/Get-WUSshPrivateKeyFile.ja.md) | サポートしている SSH の秘密鍵のヘッダーを持つファイルを一覧表示する。 |
| [`Get-WUStartupEntry`](commands/Get-WUStartupEntry.ja.md) | Windows のスタートアップの項目を取得する。 |
| [`Get-WUUnusedPort`](commands/Get-WUUnusedPort.ja.md) | ローカルで利用可能な TCP ポートを取得する。 |
| [`Get-WUUsbDevice`](commands/Get-WUUsbDevice.ja.md) | USB のストレージディスクを一覧表示する。 |
| [`Get-WUVisualStudioCodeExtension`](commands/Get-WUVisualStudioCodeExtension.ja.md) | インストールされている Visual Studio Code の拡張機能を一覧表示する。 |
| [`Get-WUWindowsAutoLogon`](commands/Get-WUWindowsAutoLogon.ja.md) | Windows の自動ログオンの構成を読み取る。 |
| [`Import-WUCertificateAuthority`](commands/Import-WUCertificateAuthority.ja.md) | 公開 CA 証明書を Windows の信頼されたルートストアにインポートする。 |
| [`Import-WUDotEnv`](commands/Import-WUDotEnv.ja.md) | dotenv の代入を現在の PowerShell プロセスに読み込む。 |
| [`Install-WU7Zip`](commands/Install-WU7Zip.ja.md) | Windows パッケージマネージャーで 7-Zip をインストールする。 |
| [`Install-WU7ZipPowerShellModule`](commands/Install-WU7ZipPowerShellModule.ja.md) | PowerShell ギャラリーから 7Zip4Powershell をインストールする。 |
| [`Install-WUAdobeAcrobatReader`](commands/Install-WUAdobeAcrobatReader.ja.md) | Windows パッケージマネージャーで Adobe Acrobat Reader をインストールする。 |
| [`Install-WUAltImeAhk`](commands/Install-WUAltImeAhk.ja.md) | alt-ime-ahk をインストールし、サインイン後に起動するように構成する。 |
| [`Install-WUAndroidBuildTool`](commands/Install-WUAndroidBuildTool.ja.md) | Android SDK Build Tools のパッケージをインストールする。 |
| [`Install-WUAndroidCli`](commands/Install-WUAndroidCli.ja.md) | Windows に Android CLI をインストールする。 |
| [`Install-WUAndroidCommandLineTool`](commands/Install-WUAndroidCommandLineTool.ja.md) | Android SDK Command-Line Tools のパッケージをインストールする。 |
| [`Install-WUAndroidEmulator`](commands/Install-WUAndroidEmulator.ja.md) | Android Emulator のパッケージがない場合又はバージョンを要求した場合に、そのパッケージをインストールする。 |
| [`Install-WUAndroidPlatformTool`](commands/Install-WUAndroidPlatformTool.ja.md) | Android Platform Tools のパッケージがない場合又はバージョンを要求した場合に、そのパッケージをインストールする。 |
| [`Install-WUAndroidSdk`](commands/Install-WUAndroidSdk.ja.md) | Android CLI、SDK Platform、Build Tools、Platform Tools、Emulator 及び Command-Line Tools をインストールする。 |
| [`Install-WUAndroidSdkPlatform`](commands/Install-WUAndroidSdkPlatform.ja.md) | API レベルの Android SDK Platform のパッケージをインストールする。 |
| [`Install-WUAndroidStudio`](commands/Install-WUAndroidStudio.ja.md) | Windows パッケージマネージャーで Android Studio をインストールする。 |
| [`Install-WUAntigravity`](commands/Install-WUAntigravity.ja.md) | Windows パッケージマネージャーで Antigravity をインストールする。 |
| [`Install-WUAntigravityIde`](commands/Install-WUAntigravityIde.ja.md) | Windows パッケージマネージャーで Antigravity IDE をインストールする。 |
| [`Install-WUAria2`](commands/Install-WUAria2.ja.md) | Windows パッケージマネージャーで Aria2 をインストールする。 |
| [`Install-WUAutoHotkey`](commands/Install-WUAutoHotkey.ja.md) | Windows パッケージマネージャーで AutoHotkey をインストールする。 |
| [`Install-WUAutoruns`](commands/Install-WUAutoruns.ja.md) | Windows パッケージマネージャーで Autoruns をインストールする。 |
| [`Install-WUBrave`](commands/Install-WUBrave.ja.md) | Windows パッケージマネージャーで Brave をインストールする。 |
| [`Install-WUChatGpt`](commands/Install-WUChatGpt.ja.md) | Windows パッケージマネージャーで ChatGPT をインストールする。 |
| [`Install-WUChrome`](commands/Install-WUChrome.ja.md) | Windows パッケージマネージャーで Google Chrome をインストールする。 |
| [`Install-WUChromeRemoteDesktopHost`](commands/Install-WUChromeRemoteDesktopHost.ja.md) | Windows パッケージマネージャーで Chrome リモートデスクトップのホストをインストールする。 |
| [`Install-WUChromium`](commands/Install-WUChromium.ja.md) | Windows パッケージマネージャーで Chromium をインストールする。 |
| [`Install-WUCica`](commands/Install-WUCica.ja.md) | 現在の Windows ユーザーに Cica をインストールする。 |
| [`Install-WUClaudeCode`](commands/Install-WUClaudeCode.ja.md) | Windows パッケージマネージャーで Claude Code をインストールする。 |
| [`Install-WUClaudeDesktop`](commands/Install-WUClaudeDesktop.ja.md) | Windows パッケージマネージャーで Claude Desktop をインストールする。 |
| [`Install-WUCodex`](commands/Install-WUCodex.ja.md) | Windows パッケージマネージャーで Codex CLI をインストールする。 |
| [`Install-WUCopyQ`](commands/Install-WUCopyQ.ja.md) | Windows パッケージマネージャーで CopyQ をインストールする。 |
| [`Install-WUCrystalDiskInfo`](commands/Install-WUCrystalDiskInfo.ja.md) | Windows パッケージマネージャーで CrystalDiskInfo をインストールする。 |
| [`Install-WUCrystalDiskMark`](commands/Install-WUCrystalDiskMark.ja.md) | Windows パッケージマネージャーで CrystalDiskMark をインストールする。 |
| [`Install-WUCuda`](commands/Install-WUCuda.ja.md) | Windows パッケージマネージャーで NVIDIA CUDA Toolkit をインストールする。 |
| [`Install-WUCudnn`](commands/Install-WUCudnn.ja.md) | 選択した CUDA 用の Windows の cuDNN パッケージをインストールする。 |
| [`Install-WUCursor`](commands/Install-WUCursor.ja.md) | Windows パッケージマネージャーで Cursor をインストールする。 |
| [`Install-WUDiscord`](commands/Install-WUDiscord.ja.md) | Windows パッケージマネージャーで Discord をインストールする。 |
| [`Install-WUDotNetFrameworkDeveloperPack`](commands/Install-WUDotNetFrameworkDeveloperPack.ja.md) | Windows パッケージマネージャーで .NET Framework Developer Pack をインストールする。 |
| [`Install-WUDotNetSdk`](commands/Install-WUDotNetSdk.ja.md) | Windows パッケージマネージャーで、選択したメジャーリリースの .NET SDK をインストールする。 |
| [`Install-WUDropbox`](commands/Install-WUDropbox.ja.md) | Windows パッケージマネージャーで Dropbox をインストールする。 |
| [`Install-WUEverything`](commands/Install-WUEverything.ja.md) | Windows パッケージマネージャーで Everything をインストールする。 |
| [`Install-WUEverythingCli`](commands/Install-WUEverythingCli.ja.md) | Windows パッケージマネージャーで Everything CLI をインストールする。 |
| [`Install-WUExifTool`](commands/Install-WUExifTool.ja.md) | Windows パッケージマネージャーで ExifTool をインストールする。 |
| [`Install-WUExpressVpn`](commands/Install-WUExpressVpn.ja.md) | Windows パッケージマネージャーで ExpressVPN をインストールする。 |
| [`Install-WUFd`](commands/Install-WUFd.ja.md) | Windows パッケージマネージャーで fd をインストールする。 |
| [`Install-WUFfmpeg`](commands/Install-WUFfmpeg.ja.md) | Windows パッケージマネージャーで FFmpeg をインストールする。 |
| [`Install-WUFirefox`](commands/Install-WUFirefox.ja.md) | Windows パッケージマネージャーで Firefox をインストールする。 |
| [`Install-WUFlaUInspect`](commands/Install-WUFlaUInspect.ja.md) | Windows パッケージマネージャーで FlaUInspect をインストールする。 |
| [`Install-WUFlowLauncher`](commands/Install-WUFlowLauncher.ja.md) | Windows パッケージマネージャーで Flow Launcher をインストールする。 |
| [`Install-WUFlutterSdk`](commands/Install-WUFlutterSdk.ja.md) | Windows に Flutter SDK をインストールする。 |
| [`Install-WUFoobar2000`](commands/Install-WUFoobar2000.ja.md) | Windows パッケージマネージャーで foobar2000 をインストールする。 |
| [`Install-WUFoobar2000EncoderPack`](commands/Install-WUFoobar2000EncoderPack.ja.md) | Windows パッケージマネージャーで foobar2000 Encoder Pack をインストールする。 |
| [`Install-WUGimp`](commands/Install-WUGimp.ja.md) | Windows パッケージマネージャーで GIMP をインストールする。 |
| [`Install-WUGit`](commands/Install-WUGit.ja.md) | Git のコマンドが利用できない場合に、Git for Windows をインストールする。 |
| [`Install-WUGitCredentialManager`](commands/Install-WUGitCredentialManager.ja.md) | 現在のユーザーに Git Credential Manager をインストールする。 |
| [`Install-WUGitHubCli`](commands/Install-WUGitHubCli.ja.md) | Windows パッケージマネージャーで GitHub CLI をインストールする。 |
| [`Install-WUGitVersion`](commands/Install-WUGitVersion.ja.md) | Windows パッケージマネージャーで GitVersion をインストールする。 |
| [`Install-WUGmic`](commands/Install-WUGmic.ja.md) | GIMP 用の G&#39;MIC プラグインをインストールする。 |
| [`Install-WUGo`](commands/Install-WUGo.ja.md) | Windows パッケージマネージャーで Go をインストールする。 |
| [`Install-WUGoogleDrive`](commands/Install-WUGoogleDrive.ja.md) | Windows パッケージマネージャーで Google ドライブをインストールする。 |
| [`Install-WUGoogleJapaneseInput`](commands/Install-WUGoogleJapaneseInput.ja.md) | Windows パッケージマネージャーで Google 日本語入力をインストールする。 |
| [`Install-WUGraphviz`](commands/Install-WUGraphviz.ja.md) | Windows パッケージマネージャーで Graphviz をインストールする。 |
| [`Install-WUHwInfo`](commands/Install-WUHwInfo.ja.md) | Windows パッケージマネージャーで HWiNFO をインストールする。 |
| [`Install-WUImageMagick`](commands/Install-WUImageMagick.ja.md) | Windows パッケージマネージャーで ImageMagick をインストールする。 |
| [`Install-WUJDownloader`](commands/Install-WUJDownloader.ja.md) | Windows パッケージマネージャーで JDownloader をインストールする。 |
| [`Install-WUJdk`](commands/Install-WUJdk.ja.md) | Windows パッケージマネージャーで Temurin JDK をインストールする。 |
| [`Install-WUKLiteCodecPack`](commands/Install-WUKLiteCodecPack.ja.md) | Windows パッケージマネージャーで K-Lite Codec Pack をインストールする。 |
| [`Install-WULine`](commands/Install-WULine.ja.md) | Microsoft Store から LINE Desktop をインストールする。 |
| [`Install-WUMediaCreationTool`](commands/Install-WUMediaCreationTool.ja.md) | Windows パッケージマネージャーでメディア作成ツールをインストールする。 |
| [`Install-WUMegaSync`](commands/Install-WUMegaSync.ja.md) | Windows パッケージマネージャーで MEGAsync をインストールする。 |
| [`Install-WUMicrosoftOffice`](commands/Install-WUMicrosoftOffice.ja.md) | Microsoft 365 Apps、又は Office 展開ツールの構成を指定した Office をインストールする。 |
| [`Install-WUMicrosoftTeams`](commands/Install-WUMicrosoftTeams.ja.md) | Windows パッケージマネージャーで Microsoft Teams をインストールする。 |
| [`Install-WUMonaspace`](commands/Install-WUMonaspace.ja.md) | 現在のユーザーに Monaspace の可変フォントをインストールする。 |
| [`Install-WUMpvNet`](commands/Install-WUMpvNet.ja.md) | Windows パッケージマネージャーで mpv.net をインストールする。 |
| [`Install-WUNeeView`](commands/Install-WUNeeView.ja.md) | Windows パッケージマネージャーで NeeView をインストールする。 |
| [`Install-WUNodeJs`](commands/Install-WUNodeJs.ja.md) | Windows パッケージマネージャーで Node.js をインストールする。 |
| [`Install-WUNordVpn`](commands/Install-WUNordVpn.ja.md) | Windows パッケージマネージャーで NordVPN をインストールする。 |
| [`Install-WUNotoSansJp`](commands/Install-WUNotoSansJp.ja.md) | 現在のユーザーに Noto Sans JP の可変フォントをインストールする。 |
| [`Install-WUNotoSansMonoCjkJp`](commands/Install-WUNotoSansMonoCjkJp.ja.md) | 現在の Windows ユーザーに Noto Sans Mono CJK JP をインストールする。 |
| [`Install-WUNotoSerifJp`](commands/Install-WUNotoSerifJp.ja.md) | 現在のユーザーに Noto Serif JP の可変フォントをインストールする。 |
| [`Install-WUNuGet`](commands/Install-WUNuGet.ja.md) | Windows パッケージマネージャーで NuGet をインストールする。 |
| [`Install-WUObsStudio`](commands/Install-WUObsStudio.ja.md) | Windows パッケージマネージャーで OBS Studio をインストールする。 |
| [`Install-WUOneDrive`](commands/Install-WUOneDrive.ja.md) | Windows パッケージマネージャーで OneDrive をインストールする。 |
| [`Install-WUOpenCode`](commands/Install-WUOpenCode.ja.md) | Windows パッケージマネージャーで OpenCode をインストールする。 |
| [`Install-WUOpenSshServer`](commands/Install-WUOpenSshServer.ja.md) | Windows のオプション機能の OpenSSH サーバーをインストールする。 |
| [`Install-WUOpenSsl`](commands/Install-WUOpenSsl.ja.md) | Windows パッケージマネージャーで OpenSSL をインストールする。 |
| [`Install-WUPSScriptAnalyzer`](commands/Install-WUPSScriptAnalyzer.ja.md) | PowerShell ギャラリーから PSScriptAnalyzer をインストールする。 |
| [`Install-WUPSWindowsUpdate`](commands/Install-WUPSWindowsUpdate.ja.md) | PowerShell ギャラリーから PSWindowsUpdate をインストールする。 |
| [`Install-WUPhraseExpress`](commands/Install-WUPhraseExpress.ja.md) | Windows パッケージマネージャーで PhraseExpress をインストールする。 |
| [`Install-WUPicView`](commands/Install-WUPicView.ja.md) | 画像ビューアーの PicView をインストールする。 |
| [`Install-WUPipx`](commands/Install-WUPipx.ja.md) | 既存の Python のインストールに pipx をインストールする。 |
| [`Install-WUPlantUml`](commands/Install-WUPlantUml.ja.md) | PlantUML の jar ファイル及び Windows のコマンドラッパーをインストールする。 |
| [`Install-WUPnpm`](commands/Install-WUPnpm.ja.md) | Windows パッケージマネージャーで pnpm をインストールする。 |
| [`Install-WUPostgreSql`](commands/Install-WUPostgreSql.ja.md) | Windows パッケージマネージャーで PostgreSQL をインストールする。 |
| [`Install-WUPowerShell`](commands/Install-WUPowerShell.ja.md) | Windows パッケージマネージャーで PowerShell をインストールする。 |
| [`Install-WUPython`](commands/Install-WUPython.ja.md) | Windows パッケージマネージャーで Python をインストールする。 |
| [`Install-WUQBittorrent`](commands/Install-WUQBittorrent.ja.md) | Windows パッケージマネージャーで qBittorrent をインストールする。 |
| [`Install-WUQmkCli`](commands/Install-WUQmkCli.ja.md) | Windows の QMK MSYS 環境及び QMK CLI をインストールする。 |
| [`Install-WUQmkToolbox`](commands/Install-WUQmkToolbox.ja.md) | Windows パッケージマネージャーで QMK Toolbox をインストールする。 |
| [`Install-WURancherDesktop`](commands/Install-WURancherDesktop.ja.md) | Windows パッケージマネージャーで Rancher Desktop をインストールする。 |
| [`Install-WURevoUninstaller`](commands/Install-WURevoUninstaller.ja.md) | Windows パッケージマネージャーで Revo Uninstaller をインストールする。 |
| [`Install-WURipgrep`](commands/Install-WURipgrep.ja.md) | Windows パッケージマネージャーで ripgrep をインストールする。 |
| [`Install-WURuby`](commands/Install-WURuby.ja.md) | Windows パッケージマネージャーで Ruby をインストールする。 |
| [`Install-WURufus`](commands/Install-WURufus.ja.md) | Windows パッケージマネージャーで Rufus をインストールする。 |
| [`Install-WURust`](commands/Install-WURust.ja.md) | Windows パッケージマネージャーで Rust をインストールする。 |
| [`Install-WUShellCheck`](commands/Install-WUShellCheck.ja.md) | Windows パッケージマネージャーで ShellCheck をインストールする。 |
| [`Install-WUShfmt`](commands/Install-WUShfmt.ja.md) | Windows パッケージマネージャーで shfmt をインストールする。 |
| [`Install-WUSlack`](commands/Install-WUSlack.ja.md) | Windows パッケージマネージャーで Slack をインストールする。 |
| [`Install-WUSourceHanMono`](commands/Install-WUSourceHanMono.ja.md) | 現在の Windows ユーザーに Source Han Mono のフォントコレクションをインストールする。 |
| [`Install-WUSourceTree`](commands/Install-WUSourceTree.ja.md) | Windows パッケージマネージャーで Sourcetree をインストールする。 |
| [`Install-WUSpacedrive`](commands/Install-WUSpacedrive.ja.md) | Windows パッケージマネージャーで Spacedrive をインストールする。 |
| [`Install-WUSqlite`](commands/Install-WUSqlite.ja.md) | Windows パッケージマネージャーで SQLite をインストールする。 |
| [`Install-WUSystemInformer`](commands/Install-WUSystemInformer.ja.md) | Windows パッケージマネージャーで System Informer をインストールする。 |
| [`Install-WUThunderbird`](commands/Install-WUThunderbird.ja.md) | Windows パッケージマネージャーで Thunderbird をインストールする。 |
| [`Install-WUTorBrowser`](commands/Install-WUTorBrowser.ja.md) | Windows パッケージマネージャーで Tor Browser をインストールする。 |
| [`Install-WUTortoiseSvn`](commands/Install-WUTortoiseSvn.ja.md) | Windows パッケージマネージャーで TortoiseSVN をインストールする。 |
| [`Install-WUUdevGothic`](commands/Install-WUUdevGothic.ja.md) | 現在の Windows ユーザーに UDEV Gothic をインストールする。 |
| [`Install-WUUeli`](commands/Install-WUUeli.ja.md) | Windows パッケージマネージャーで ueli をインストールする。 |
| [`Install-WUVisualStudioBuildTools`](commands/Install-WUVisualStudioBuildTools.ja.md) | 選択したワークロードで Visual Studio Build Tools をインストールする。 |
| [`Install-WUVisualStudioCode`](commands/Install-WUVisualStudioCode.ja.md) | Windows パッケージマネージャーで Visual Studio Code をインストールする。 |
| [`Install-WUVisualStudioCommunity`](commands/Install-WUVisualStudioCommunity.ja.md) | 選択したワークロードで Visual Studio Community をインストールする。 |
| [`Install-WUWaifu2xExtensionGui`](commands/Install-WUWaifu2xExtensionGui.ja.md) | Waifu2x-Extension-GUI のポータブル版の最新の安定版リリースをインストールする。 |
| [`Install-WUWebex`](commands/Install-WUWebex.ja.md) | Windows パッケージマネージャーで Webex をインストールする。 |
| [`Install-WUWinRar`](commands/Install-WUWinRar.ja.md) | Windows パッケージマネージャーで WinRAR をインストールする。 |
| [`Install-WUWinScp`](commands/Install-WUWinScp.ja.md) | Windows パッケージマネージャーで WinSCP をインストールする。 |
| [`Install-WUWindowsUpdate`](commands/Install-WUWindowsUpdate.ja.md) | 選択した分類の Windows の更新プログラムを、再起動せずにインストールする。 |
| [`Install-WUWingetPackage`](commands/Install-WUWingetPackage.ja.md) | Windows パッケージマネージャーで、正確に指定したパッケージをインストールする。 |
| [`Install-WUWireshark`](commands/Install-WUWireshark.ja.md) | Windows パッケージマネージャーで Wireshark をインストールする。 |
| [`Install-WUZoom`](commands/Install-WUZoom.ja.md) | Windows パッケージマネージャーで Zoom をインストールする。 |
| [`Invoke-WUDefaultBrowserDownload`](commands/Invoke-WUDefaultBrowserDownload.ja.md) | 既定のブラウザーでファイルをダウンロードする。 |
| [`Invoke-WUGitBranchCreate`](commands/Invoke-WUGitBranchCreate.ja.md) | 指定したリビジョンにローカルの Git ブランチを作成する。 |
| [`Invoke-WUGitBranchCurrent`](commands/Invoke-WUGitBranchCurrent.ja.md) | 現在の Git のブランチ名を取得する。 |
| [`Invoke-WUGitBranchList`](commands/Invoke-WUGitBranchList.ja.md) | ローカル及びリモート追跡の Git ブランチを一覧表示する。 |
| [`Invoke-WUGitCherryPick`](commands/Invoke-WUGitCherryPick.ja.md) | 指定した Git のコミットをフェッチして適用する。 |
| [`Invoke-WUGitCherryPickAbort`](commands/Invoke-WUGitCherryPickAbort.ja.md) | 進行中のチェリーピックを中止する。 |
| [`Invoke-WUGitCherryPickContinue`](commands/Invoke-WUGitCherryPickContinue.ja.md) | 進行中のチェリーピックを続行する。 |
| [`Invoke-WUGitCloneShallow`](commands/Invoke-WUGitCloneShallow.ja.md) | 履歴を制限して Git リポジトリをクローンする。 |
| [`Invoke-WUGitCommitAmend`](commands/Invoke-WUGitCommitAmend.ja.md) | 最新の Git のコミットを、メッセージを変えずに修正する。 |
| [`Invoke-WUGitCommitCreate`](commands/Invoke-WUGitCommitCreate.ja.md) | 指定したメッセージで Git のコミットを作成する。 |
| [`Invoke-WUGitCommitDiscard`](commands/Invoke-WUGitCommitDiscard.ja.md) | インデックス及び作業ツリーの選択したパスを HEAD の状態に戻す。 |
| [`Invoke-WUGitCommitEdit`](commands/Invoke-WUGitCommitEdit.ja.md) | 選択した一つの Git のコミットで一時停止する対話型のリベースを開始する。 |
| [`Invoke-WUGitCommitPatch`](commands/Invoke-WUGitCommitPatch.ja.md) | Git のコミットが加えたパッチを表示する。 |
| [`Invoke-WUGitCommitRevert`](commands/Invoke-WUGitCommitRevert.ja.md) | Git のコミットを打ち消す。 |
| [`Invoke-WUGitCommitRevertWithoutCommit`](commands/Invoke-WUGitCommitRevertWithoutCommit.ja.md) | Git のコミットを打ち消し、結果をステージした状態で残す。 |
| [`Invoke-WUGitCommitUncommit`](commands/Invoke-WUGitCommitUncommit.ja.md) | HEAD を一つ前のコミットに戻し、変更はステージした状態で残す。 |
| [`Invoke-WUGitConfigEnableOriginAllFetch`](commands/Invoke-WUGitConfigEnableOriginAllFetch.ja.md) | 全てのリモートブランチをフェッチするように origin を構成する。 |
| [`Invoke-WUGitConfigEnablePruneFetch`](commands/Invoke-WUGitConfigEnablePruneFetch.ja.md) | 古くなったリモート追跡参照の自動的な削除を有効にする。 |
| [`Invoke-WUGitConfigEnableRebaseOnPull`](commands/Invoke-WUGitConfigEnableRebaseOnPull.ja.md) | Git が上流の変更をプルするときのリベースを有効にする。 |
| [`Invoke-WUGitConfigSetDefaultBranch`](commands/Invoke-WUGitConfigSetDefaultBranch.ja.md) | 新しい Git リポジトリの既定のブランチ名を設定する。 |
| [`Invoke-WUGitConfigSetEmail`](commands/Invoke-WUGitConfigSetEmail.ja.md) | Git のコミットに記録するメールアドレスを設定する。 |
| [`Invoke-WUGitConfigSetHttpBuffer`](commands/Invoke-WUGitConfigSetHttpBuffer.ja.md) | Git の HTTP 要求のバッファーサイズをバイト単位で設定する。 |
| [`Invoke-WUGitConfigSetUsername`](commands/Invoke-WUGitConfigSetUsername.ja.md) | Git のコミットに記録する作成者名を設定する。 |
| [`Invoke-WUGitConfigUseCredentialManager`](commands/Invoke-WUGitConfigUseCredentialManager.ja.md) | Git Credential Manager を Git のグローバルな資格情報ヘルパーとして選択する。 |
| [`Invoke-WUGitCredentialManagerConfigure`](commands/Invoke-WUGitCredentialManagerConfigure.ja.md) | Git Credential Manager を構成する。 |
| [`Invoke-WUGitCredentialsRemove`](commands/Invoke-WUGitCredentialsRemove.ja.md) | 保存されている HTTPS の Git の資格情報を、構成されている資格情報ヘルパーから削除する。 |
| [`Invoke-WUGitDiffFiles`](commands/Invoke-WUGitDiffFiles.ja.md) | リビジョンの範囲又は最新のコミットで変更された Git のパスを一覧表示する。 |
| [`Invoke-WUGitDiffPatch`](commands/Invoke-WUGitDiffPatch.ja.md) | リビジョンの範囲又は最新のコミットの Git のパッチを表示する。 |
| [`Invoke-WUGitDiffUncommittedFiles`](commands/Invoke-WUGitDiffUncommittedFiles.ja.md) | コミットしていない追跡対象の変更で変更された Git のパスを一覧表示する。 |
| [`Invoke-WUGitDiffUncommittedPatch`](commands/Invoke-WUGitDiffUncommittedPatch.ja.md) | コミットしていない追跡対象の変更の Git のパッチを表示する。 |
| [`Invoke-WUGitFetch`](commands/Invoke-WUGitFetch.ja.md) | リモートの Git の参照をフェッチする。 |
| [`Invoke-WUGitFetchUnshallow`](commands/Invoke-WUGitFetchUnshallow.ja.md) | シャロークローンした Git リポジトリの残りの履歴をフェッチする。 |
| [`Invoke-WUGitGlobalIgnoreAdd`](commands/Invoke-WUGitGlobalIgnoreAdd.ja.md) | 全てのリポジトリで共有する Git の無視ファイルにパターンを追加する。 |
| [`Invoke-WUGitPullBase`](commands/Invoke-WUGitPullBase.ja.md) | 基準のブランチを早送りし、元のブランチをその上にリベースする。 |
| [`Invoke-WUGitPullRebase`](commands/Invoke-WUGitPullRebase.ja.md) | リモートの変更を、リベースして現在のブランチにプルする。 |
| [`Invoke-WUGitPush`](commands/Invoke-WUGitPush.ja.md) | Git のブランチをリモートにプッシュする。 |
| [`Invoke-WUGitPushForceWithLease`](commands/Invoke-WUGitPushForceWithLease.ja.md) | 記録されているリモートの状態を確認するリースを付けて、Git のブランチをプッシュする。 |
| [`Invoke-WUGitRebaseAbort`](commands/Invoke-WUGitRebaseAbort.ja.md) | 進行中のリベースを中止する。 |
| [`Invoke-WUGitRebaseBase`](commands/Invoke-WUGitRebaseBase.ja.md) | ローカルの基準のブランチを、対応するリモートブランチの上にリベースする。 |
| [`Invoke-WUGitRebaseContinue`](commands/Invoke-WUGitRebaseContinue.ja.md) | 進行中のリベースを続行する。 |
| [`Invoke-WUGitRemoteDeleteBranch`](commands/Invoke-WUGitRemoteDeleteBranch.ja.md) | Git のリモートにあるブランチを削除する。 |
| [`Invoke-WUGitReset`](commands/Invoke-WUGitReset.ja.md) | 選択したモードで、Git を指定したリビジョンにリセットする。 |
| [`Invoke-WUGitResetRemote`](commands/Invoke-WUGitResetRemote.ja.md) | 現在の Git のブランチを、リモートの同じブランチにリセットする。 |
| [`Invoke-WUGitStashDrop`](commands/Invoke-WUGitStashDrop.ja.md) | Git のスタッシュを削除する。 |
| [`Invoke-WUGitStashList`](commands/Invoke-WUGitStashList.ja.md) | Git のスタッシュの項目を一覧表示する。 |
| [`Invoke-WUGitStashPatch`](commands/Invoke-WUGitStashPatch.ja.md) | Git のスタッシュに保存されているパッチを表示する。 |
| [`Invoke-WUGitStashPop`](commands/Invoke-WUGitStashPop.ja.md) | Git のスタッシュを適用して削除する。 |
| [`Invoke-WUGitStashPush`](commands/Invoke-WUGitStashPush.ja.md) | 追跡対象の変更及び追跡対象外の変更を Git のスタッシュに保存する。 |
| [`Invoke-WUGitSubmoduleUpdate`](commands/Invoke-WUGitSubmoduleUpdate.ja.md) | 選択した Git のサブモジュールを初期化して更新する。 |
| [`Invoke-WUHttpFileDownload`](commands/Invoke-WUHttpFileDownload.ja.md) | 自動的に再開しながら、HTTP でファイルをダウンロードする。 |
| [`Invoke-WUNativeCommand`](commands/Invoke-WUNativeCommand.ja.md) | ネイティブの実行可能ファイル又はバッチコマンドを実行し、終了状態を返す。 |
| [`Join-WUUri`](commands/Join-WUUri.ja.md) | 基準の URI に対して相対 URI を解決する。 |
| [`Merge-WUDirectory`](commands/Merge-WUDirectory.ja.md) | ディレクトリツリーをコピー先のディレクトリにコピーする。 |
| [`New-WUAndroidEmulator`](commands/New-WUAndroidEmulator.ja.md) | 既定では利用可能な最新の Pixel を使って、Android 仮想デバイスを作成する。 |
| [`New-WUBootableUsbDisk`](commands/New-WUBootableUsbDisk.ja.md) | ISO イメージを USB ディスクに書き込み、UEFI のブートメディアを作成する。 |
| [`New-WUCmdArgument`](commands/New-WUCmdArgument.ja.md) | Windows のバッチコマンド用の cmd.exe の引数文字列を作成する。 |
| [`New-WURandomString`](commands/New-WURandomString.ja.md) | 暗号論的に安全な乱数で文字列を作成する。 |
| [`New-WUSshKey`](commands/New-WUSshKey.ja.md) | Windows の OpenSSH で SSH キーを作成する。 |
| [`New-WUTimestampDirectory`](commands/New-WUTimestampDirectory.ja.md) | 現在のローカルの日時を名前にしたディレクトリを作成する。 |
| [`Out-File`](commands/Out-File.ja.md) | 既定で BOM なしの UTF-8 及び LF を使って、書式設定した出力を送る。 |
| [`Register-WUStartupEntry`](commands/Register-WUStartupEntry.ja.md) | Windows のスタートアップの項目を登録する。 |
| [`Remove-WUAndroidEmulator`](commands/Remove-WUAndroidEmulator.ja.md) | Android SDK から仮想デバイスを削除する。 |
| [`Remove-WUBrokenArchive`](commands/Remove-WUBrokenArchive.ja.md) | 整合性のエラーが確認されたアーカイブを削除する。 |
| [`Remove-WUDockerContainer`](commands/Remove-WUDockerContainer.ja.md) | 選択した Docker のコンテナーを削除する。 |
| [`Remove-WUDockerVolume`](commands/Remove-WUDockerVolume.ja.md) | 選択した Docker のボリュームを削除する。 |
| [`Remove-WUEnvironmentVariable`](commands/Remove-WUEnvironmentVariable.ja.md) | 選択した Process、User 又は Machine のスコープから環境変数を削除する。 |
| [`Remove-WUJfrogConfig`](commands/Remove-WUJfrogConfig.ja.md) | 指定した JFrog CLI のプロファイル又は全てのプロファイルを削除する。 |
| [`Remove-WUKeyboardRemapping`](commands/Remove-WUKeyboardRemapping.ja.md) | Windows のキーボードのスキャンコードの割り当てを削除する。 |
| [`Remove-WUPathEnvironmentVariable`](commands/Remove-WUPathEnvironmentVariable.ja.md) | Process、User 又は Machine の PATH の値から、選択した項目を削除する。 |
| [`Remove-WURegistryProperty`](commands/Remove-WURegistryProperty.ja.md) | レジストリのプロパティを削除する。 |
| [`Remove-WUVisualStudioCodeUserData`](commands/Remove-WUVisualStudioCodeUserData.ja.md) | Visual Studio Code の現在のユーザーのデータディレクトリを削除する。 |
| [`Repair-WUUsbDisk`](commands/Repair-WUUsbDisk.ja.md) | オフライン又は読み取り専用の USB ディスクを、再びアクセスできるようにする。 |
| [`Repair-WUUsbFileSystem`](commands/Repair-WUUsbFileSystem.ja.md) | USB ボリュームのファイルシステムをスキャン又は修復する。 |
| [`Resolve-WUPath`](commands/Resolve-WUPath.ja.md) | PowerShell のパスを解決し、必要に応じて結果が一つであることを強制する。 |
| [`Resolve-WUPathFromParameterSet`](commands/Resolve-WUPathFromParameterSet.ja.md) | パラメーターセットで選択したパスを解決する。 |
| [`Restart-WUAndroidAdbServer`](commands/Restart-WUAndroidAdbServer.ja.md) | Android Debug Bridge のサーバーを再起動する。 |
| [`Restart-WUAndroidDevice`](commands/Restart-WUAndroidDevice.ja.md) | Android デバイスを再起動する。 |
| [`Select-WUBoundParameter`](commands/Select-WUBoundParameter.ja.md) | バインドされたパラメーターの辞書から、名前を指定した項目を選択する。 |
| [`Select-WUUsbPartition`](commands/Select-WUUsbPartition.ja.md) | USB ディスク上のパーティションを選択する。 |
| [`Set-Content`](commands/Set-Content.ja.md) | 既定で BOM なしの UTF-8 及び LF を使って、コンテンツを置き換える。 |
| [`Set-WUAdvertisingIdMode`](commands/Set-WUAdvertisingIdMode.ja.md) | Windows の広告 ID のポリシーを、既定又は無効のモードに設定する。 |
| [`Set-WUAndroidDefaultDevice`](commands/Set-WUAndroidDefaultDevice.ja.md) | 現在のプロセスで ADB が使う Android デバイスを設定する。 |
| [`Set-WUCurlCertificate`](commands/Set-WUCurlCertificate.ja.md) | CURL_CA_BUNDLE を使って、curl 用の PEM の証明書バンドルを設定する。 |
| [`Set-WUEnvironmentVariable`](commands/Set-WUEnvironmentVariable.ja.md) | 選択した Process、User 又は Machine のスコープに環境変数を設定する。 |
| [`Set-WUExplorerFileExtensions`](commands/Set-WUExplorerFileExtensions.ja.md) | エクスプローラーでファイルの拡張子を表示するかを設定する。 |
| [`Set-WUExplorerHiddenFiles`](commands/Set-WUExplorerHiddenFiles.ja.md) | エクスプローラーで隠しファイルを表示するかを設定する。 |
| [`Set-WUFlutterSdkVersion`](commands/Set-WUFlutterSdkVersion.ja.md) | ディレクトリを指定して、インストール済みの Flutter SDK を選択する。 |
| [`Set-WUGoogleDns`](commands/Set-WUGoogleDns.ja.md) | 選択したネットワークインターフェイスに Google Public DNS を設定する。 |
| [`Set-WUGoogleJapaneseInputHalfWidthSpace`](commands/Set-WUGoogleJapaneseInputHalfWidthSpace.ja.md) | Google 日本語入力のスペースの文字幅を設定する。 |
| [`Set-WUGoogleJapaneseInputKeymap`](commands/Set-WUGoogleJapaneseInputKeymap.ja.md) | Google 日本語入力が使うキー設定を選択する。 |
| [`Set-WUHostName`](commands/Set-WUHostName.ja.md) | ローカルの Windows のコンピューター名を変更する。 |
| [`Set-WUJapaneseImeHalfWidthInput`](commands/Set-WUJapaneseImeHalfWidthInput.ja.md) | Microsoft IME のスペース、数字及び英字の入力を半角にする。 |
| [`Set-WUJapaneseKeyboardLayout`](commands/Set-WUJapaneseKeyboardLayout.ja.md) | 日本語の Microsoft IME で使う物理的なキーボードの配列を設定する。 |
| [`Set-WUJavaExtraCaCertificate`](commands/Set-WUJavaExtraCaCertificate.ja.md) | 追加の CA 証明書を JAVA_HOME のトラストストアにインポートし、JAVA_TOOL_OPTIONS を構成する。 |
| [`Set-WUJdkVersion`](commands/Set-WUJdkVersion.ja.md) | ディレクトリを指定して、インストール済みの JDK を選択する。 |
| [`Set-WUKeyboardRemapping`](commands/Set-WUKeyboardRemapping.ja.md) | Windows のキーボードのスキャンコードの割り当てを設定する。 |
| [`Set-WUKeyboardRepeat`](commands/Set-WUKeyboardRepeat.ja.md) | Windows のキーボードのリピート開始までの時間及びリピートの速度を設定する。 |
| [`Set-WUNativeCommandEncoding`](commands/Set-WUNativeCommandEncoding.ja.md) | ネイティブコマンドの入出力のエンコーディングを UTF-8 に設定する。 |
| [`Set-WUNodeExtraCaCertificate`](commands/Set-WUNodeExtraCaCertificate.ja.md) | Node.js の追加の CA 証明書の環境変数を設定する。 |
| [`Set-WUPnpmStoreDirectory`](commands/Set-WUPnpmStoreDirectory.ja.md) | ユーザー又はプロジェクトの pnpm のストアの場所を設定する。 |
| [`Set-WUPointerSpeed`](commands/Set-WUPointerSpeed.ja.md) | マウス又は高精度タッチパッドの Windows のポインターの速度を設定する。 |
| [`Set-WUProgressPreference`](commands/Set-WUProgressPreference.ja.md) | 現在の PowerShell のセッションの進行状況の設定を設定する。 |
| [`Set-WURegistryProperty`](commands/Set-WURegistryProperty.ja.md) | レジストリのプロパティを設定する。 |
| [`Set-WURubyVersion`](commands/Set-WURubyVersion.ja.md) | ディレクトリを指定して、インストール済みの Ruby を選択する。 |
| [`Set-WUSshConfig`](commands/Set-WUSshConfig.ja.md) | ホストに、サポートしている SSH のオプションを一つ設定する。 |
| [`Set-WUStaticIPAddress`](commands/Set-WUStaticIPAddress.ja.md) | Windows のネットワークインターフェイスに静的な IPv4 アドレスを割り当てる。 |
| [`Set-WUTaskbarAlignment`](commands/Set-WUTaskbarAlignment.ja.md) | Windows 11 のタスクバーの配置を設定する。 |
| [`Set-WUTaskbarSearchMode`](commands/Set-WUTaskbarSearchMode.ja.md) | Windows 11 のタスクバーの検索の表示方法を設定する。 |
| [`Set-WUWheelScrollLines`](commands/Set-WUWheelScrollLines.ja.md) | マウスホイールの 1 段階あたりの行数を設定する。 |
| [`Set-WUWindowsAnimation`](commands/Set-WUWindowsAnimation.ja.md) | Windows のアプリケーションのクライアント領域のアニメーションを設定する。 |
| [`Set-WUWindowsUpdateNotificationLevel`](commands/Set-WUWindowsUpdateNotificationLevel.ja.md) | Windows Update の通知レベルを設定する。 |
| [`Split-WUNewLine`](commands/Split-WUNewLine.ja.md) | LF 又は CRLF の改行で、テキストを行に分割する。 |
| [`Start-WUAndroidAdbServer`](commands/Start-WUAndroidAdbServer.ja.md) | Android Debug Bridge のサーバーを開始する。 |
| [`Start-WUAndroidEmulator`](commands/Start-WUAndroidEmulator.ja.md) | 一つ以上のローカルの Android 仮想デバイスを起動する。 |
| [`Start-WUAndroidScreenCapture`](commands/Start-WUAndroidScreenCapture.ja.md) | 一定の間隔で Android のスクリーンショットを保存する。 |
| [`Start-WUDockerContainer`](commands/Start-WUDockerContainer.ja.md) | Docker のコンテナーを開始する。 |
| [`Start-WUHostPacketCapture`](commands/Start-WUHostPacketCapture.ja.md) | 選択したホストについて、ローカルの Windows のネットワークトラフィックをキャプチャする。 |
| [`Start-WUPSScriptAsAdmin`](commands/Start-WUPSScriptAsAdmin.ja.md) | PowerShell スクリプトを管理者として開始する。 |
| [`Stop-WUAndroidAdbServer`](commands/Stop-WUAndroidAdbServer.ja.md) | Android Debug Bridge のサーバーを停止する。 |
| [`Stop-WUAndroidEmulator`](commands/Stop-WUAndroidEmulator.ja.md) | ADB のシリアル番号を指定して、実行中の Android エミュレーターを停止する。 |
| [`Stop-WUDockerContainer`](commands/Stop-WUDockerContainer.ja.md) | 選択した Docker のコンテナーを停止する。 |
| [`Test-WUAndroidEmulatorPort`](commands/Test-WUAndroidEmulatorPort.ja.md) | Android エミュレーターのコンソールポートが利用可能かをテストする。 |
| [`Test-WUArchive`](commands/Test-WUArchive.ja.md) | アーカイブファイルの整合性をテストする。 |
| [`Test-WUCommand`](commands/Test-WUCommand.ja.md) | コマンドが利用可能かをテストする。 |
| [`Test-WUNewWindowsFeatureUpdate`](commands/Test-WUNewWindowsFeatureUpdate.ja.md) | Windows Update が Windows 11 の機能更新プログラムを提供しているかを確認する。 |
| [`Test-WUPSScript`](commands/Test-WUPSScript.ja.md) | PowerShell スクリプトの構文をテストする。 |
| [`Test-WUPathProperty`](commands/Test-WUPathProperty.ja.md) | PowerShell のパスが存在し、省略可能な項目の種類の要件に一致するかをテストする。 |
| [`Unregister-WUStartupEntry`](commands/Unregister-WUStartupEntry.ja.md) | Windows のスタートアップの項目の登録を解除する。 |
| [`Update-WUProcessEnvironment`](commands/Update-WUProcessEnvironment.ja.md) | Machine 及び User の環境変数を、現在の PowerShell のプロセスに読み込み直す。 |
| [`Update-WUSshConfig`](commands/Update-WUSshConfig.ja.md) | 管理している SSH クライアントのホストの項目を更新する。 |
| [`Wait-WUAndroidDevice`](commands/Wait-WUAndroidDevice.ja.md) | Android デバイスが ADB のコマンドを受け付ける準備ができるまで待つ。 |
| [`Wait-WUAndroidDevicePath`](commands/Wait-WUAndroidDevicePath.ja.md) | Android デバイス上にパスが存在するようになるまで待つ。 |
| [`Watch-WUAndroidLog`](commands/Watch-WUAndroidLog.ja.md) | Android デバイスのログを追跡する。 |
| [`Watch-WUDockerContainerLog`](commands/Watch-WUDockerContainerLog.ja.md) | Docker コンテナーのログを追跡する。 |
| [`Write-WUUsbDiskImage`](commands/Write-WUUsbDiskImage.ja.md) | 明確に特定した USB ディスクに、ディスクの生イメージを書き込む。 |

コマンドの完全なヘルプを表示するには、以下を実行します。

```powershell
Get-Help -Name '<CommandName>' -Full
```

名前でコマンドを探すには、以下を実行します。

```powershell
Get-Command -Module 'PSWinUtil' -Name '*Android*'
```
