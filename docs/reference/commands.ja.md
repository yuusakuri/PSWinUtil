# コマンドリファレンス

[English](commands.md) | 日本語

次の表に、公開コマンドを示します。コマンド名から各コマンドのヘルプを開けます。`Get-Help`は、PowerShellのUIカルチャーに応じて同じヘルプを日本語又は英語で表示します。その他のカルチャーでは英語で表示します。

| コマンド | 概要 |
| --- | --- |
| [`Add-Content`](commands/Add-Content.ja.md) | 既定でBOMなしのUTF-8及びLFを使ってコンテンツを追加する。 |
| [`Add-WUPathEnvironmentVariable`](commands/Add-WUPathEnvironmentVariable.ja.md) | PATH環境変数にパスを追加する。 |
| [`Add-WUSshKey`](commands/Add-WUSshKey.ja.md) | 既存の秘密鍵をSSHエージェントに追加する。 |
| [`Assert-WUCommand`](commands/Assert-WUCommand.ja.md) | 指定した名前のコマンドがPATHにない場合に例外をスローする。 |
| [`Assert-WUPSScript`](commands/Assert-WUPSScript.ja.md) | PowerShellスクリプトに構文エラーがある場合に例外をスローする。 |
| [`Assert-WUPathProperty`](commands/Assert-WUPathProperty.ja.md) | 解決したPowerShellのパスが、存在及び項目の種類の要件を満たすかを検証する。 |
| [`Clear-WUAndroidLog`](commands/Clear-WUAndroidLog.ja.md) | Androidデバイスのログバッファーを消去する。 |
| [`Clear-WUDirectory`](commands/Clear-WUDirectory.ja.md) | ディレクトリの内容を削除する。 |
| [`Compare-WUDirectory`](commands/Compare-WUDirectory.ja.md) | 二つのディレクトリのファイルの相対パス及び内容を比較する。 |
| [`Compare-WUPath`](commands/Compare-WUPath.ja.md) | PATH環境変数の二つの項目を比較する。 |
| [`Confirm-WUAction`](commands/Confirm-WUAction.ja.md) | はい又はいいえの回答を求め、回答がはいかどうかを返す。 |
| [`Connect-WUDockerArtifactory`](commands/Connect-WUDockerArtifactory.ja.md) | アクセストークンを使ってArtifactoryのDockerレジストリにサインインする。 |
| [`Convert-WUUri`](commands/Convert-WUUri.ja.md) | 選択した構成要素を取り除いてURIを変換する。 |
| [`ConvertTo-WUCmdArgument`](commands/ConvertTo-WUCmdArgument.ja.md) | Windowsのバッチコマンドに渡す、サポートされている引数の値を引用符で囲む。 |
| [`ConvertTo-WUCommandLineArgument`](commands/ConvertTo-WUCommandLineArgument.ja.md) | Windowsの実行可能ファイルのコマンドラインに渡す引数を引用符で囲む。 |
| [`ConvertTo-WUFullPath`](commands/ConvertTo-WUFullPath.ja.md) | ファイルシステムのパスを完全修飾パスに変換する。 |
| [`ConvertTo-WUNativeCommandArgument`](commands/ConvertTo-WUNativeCommandArgument.ja.md) | ネイティブコマンドの引数の値を変換する。 |
| [`ConvertTo-WUPSStringLiteral`](commands/ConvertTo-WUPSStringLiteral.ja.md) | 文字列をPowerShellの文字列リテラルに変換する。 |
| [`Copy-WUAndroidFileFromDevice`](commands/Copy-WUAndroidFileFromDevice.ja.md) | Androidデバイスからファイルをコピーする。 |
| [`Copy-WUAndroidFileToDevice`](commands/Copy-WUAndroidFileToDevice.ja.md) | Androidデバイスにファイルをコピーする。 |
| [`Copy-WUDockerFileFromContainer`](commands/Copy-WUDockerFileFromContainer.ja.md) | Dockerコンテナーからファイルをコピーする。 |
| [`Copy-WUDockerFileToContainer`](commands/Copy-WUDockerFileToContainer.ja.md) | Dockerコンテナーにファイルをコピーする。 |
| [`Disable-WUAppLaunchTracking`](commands/Disable-WUAppLaunchTracking.ja.md) | アプリの起動の追跡を無効にする。 |
| [`Disable-WUAppSuggestions`](commands/Disable-WUAppSuggestions.ja.md) | アプリの提案を無効にする。 |
| [`Disable-WUAutomaticLock`](commands/Disable-WUAutomaticLock.ja.md) | ユーザーが操作しない状態が続いた後の自動ロックを無効にする。 |
| [`Disable-WUAutomaticUpdate`](commands/Disable-WUAutomaticUpdate.ja.md) | ダウンロードの前に通知するようにWindows Updateを構成する。 |
| [`Disable-WUClassicContextMenu`](commands/Disable-WUClassicContextMenu.ja.md) | Windows 11のエクスプローラーの従来のコンテキストメニューを無効にする。 |
| [`Disable-WUCommandOverride`](commands/Disable-WUCommandOverride.ja.md) | コマンドの上書きを無効にする。 |
| [`Disable-WUDarkMode`](commands/Disable-WUDarkMode.ja.md) | ダークモードを無効にする。 |
| [`Disable-WUDeviceSetupSuggestions`](commands/Disable-WUDeviceSetupSuggestions.ja.md) | デバイスのセットアップの提案を無効にする。 |
| [`Disable-WUEdgeFirstRunExperience`](commands/Disable-WUEdgeFirstRunExperience.ja.md) | Microsoft Edgeの初回実行エクスペリエンスを無効にする。 |
| [`Disable-WUFileHistory`](commands/Disable-WUFileHistory.ja.md) | ファイル履歴を無効にする。 |
| [`Disable-WULockScreen`](commands/Disable-WULockScreen.ja.md) | ロック画面を無効にする。 |
| [`Disable-WULockWorkstation`](commands/Disable-WULockWorkstation.ja.md) | ワークステーションのロックを無効にする。 |
| [`Disable-WULongPaths`](commands/Disable-WULongPaths.ja.md) | Windowsの長いパスを無効にする。 |
| [`Disable-WURequireSignInOnWakeup`](commands/Disable-WURequireSignInOnWakeup.ja.md) | スリープ解除後のサインインを無効にする。 |
| [`Disable-WUSaveZoneInformation`](commands/Disable-WUSaveZoneInformation.ja.md) | ダウンロードしたファイルのゾーン情報を無効にする。 |
| [`Disable-WUSleep`](commands/Disable-WUSleep.ja.md) | 選択した電源での自動スリープを無効にする。 |
| [`Disable-WUSmartScreenInShell`](commands/Disable-WUSmartScreenInShell.ja.md) | WindowsシェルのSmartScreenを無効にする。 |
| [`Disable-WUUac`](commands/Disable-WUUac.ja.md) | ユーザーアカウント制御を無効にする。 |
| [`Disable-WUWebsiteAccessToLanguageList`](commands/Disable-WUWebsiteAccessToLanguageList.ja.md) | Webサイトによる言語リストへのアクセスを無効にする。 |
| [`Disable-WUWidgets`](commands/Disable-WUWidgets.ja.md) | Windowsウィジェットを無効にする。 |
| [`Disable-WUWindowsAutoLogon`](commands/Disable-WUWindowsAutoLogon.ja.md) | Windowsの自動ログオンを無効にする。 |
| [`Disable-WUWindowsHelloForBusiness`](commands/Disable-WUWindowsHelloForBusiness.ja.md) | Windows Hello for Businessを無効にする。 |
| [`Disable-WUWindowsMediaPlayerFirstUseDialogBoxes`](commands/Disable-WUWindowsMediaPlayerFirstUseDialogBoxes.ja.md) | Windows Media Playerの初回使用時のダイアログボックスを無効にする。 |
| [`Disable-WUWindowsSecurityAllNotifications`](commands/Disable-WUWindowsSecurityAllNotifications.ja.md) | Windowsセキュリティの全ての通知を無効にする。 |
| [`Disable-WUWindowsSecurityNonCriticalNotifications`](commands/Disable-WUWindowsSecurityNonCriticalNotifications.ja.md) | Windowsセキュリティの重要でない通知を無効にする。 |
| [`Edit-WUSshKey`](commands/Edit-WUSshKey.ja.md) | SSHキーのパスフレーズ又はコメントを変更する。 |
| [`Enable-WUAppLaunchTracking`](commands/Enable-WUAppLaunchTracking.ja.md) | アプリの起動の追跡を有効にする。 |
| [`Enable-WUAppSuggestions`](commands/Enable-WUAppSuggestions.ja.md) | アプリの提案を有効にする。 |
| [`Enable-WUAutomaticLock`](commands/Enable-WUAutomaticLock.ja.md) | ユーザーが操作しない状態が続いた後の自動ロックを有効にする。 |
| [`Enable-WUAutomaticUpdate`](commands/Enable-WUAutomaticUpdate.ja.md) | Windows Updateの定期的なインストールを有効にする。 |
| [`Enable-WUClassicContextMenu`](commands/Enable-WUClassicContextMenu.ja.md) | Windows 11のエクスプローラーの従来のコンテキストメニューを有効にする。 |
| [`Enable-WUCommandOverride`](commands/Enable-WUCommandOverride.ja.md) | コマンドの上書きを有効にする。 |
| [`Enable-WUDarkMode`](commands/Enable-WUDarkMode.ja.md) | ダークモードを有効にする。 |
| [`Enable-WUDeviceSetupSuggestions`](commands/Enable-WUDeviceSetupSuggestions.ja.md) | デバイスのセットアップの提案を有効にする。 |
| [`Enable-WUEdgeFirstRunExperience`](commands/Enable-WUEdgeFirstRunExperience.ja.md) | Microsoft Edgeの初回実行エクスペリエンスを有効にする。 |
| [`Enable-WUFileHistory`](commands/Enable-WUFileHistory.ja.md) | ファイル履歴を有効にする。 |
| [`Enable-WUGoogleJapaneseInput`](commands/Enable-WUGoogleJapaneseInput.ja.md) | 現在のユーザーにGoogle日本語入力を追加する。 |
| [`Enable-WULockScreen`](commands/Enable-WULockScreen.ja.md) | ロック画面を有効にする。 |
| [`Enable-WULockWorkstation`](commands/Enable-WULockWorkstation.ja.md) | ワークステーションのロックを有効にする。 |
| [`Enable-WULongPaths`](commands/Enable-WULongPaths.ja.md) | Windowsの長いパスを有効にする。 |
| [`Enable-WUNodeCorepack`](commands/Enable-WUNodeCorepack.ja.md) | Node.jsのCorepackによるパッケージマネージャーのshimを有効にする。 |
| [`Enable-WURequireSignInOnWakeup`](commands/Enable-WURequireSignInOnWakeup.ja.md) | スリープ解除後のサインインを有効にする。 |
| [`Enable-WUSaveZoneInformation`](commands/Enable-WUSaveZoneInformation.ja.md) | ダウンロードしたファイルのゾーン情報を有効にする。 |
| [`Enable-WUSleep`](commands/Enable-WUSleep.ja.md) | 選択した電源での自動スリープを有効にする。 |
| [`Enable-WUSmartScreenInShell`](commands/Enable-WUSmartScreenInShell.ja.md) | WindowsシェルのSmartScreenを有効にする。 |
| [`Enable-WUSshAutoAddKey`](commands/Enable-WUSshAutoAddKey.ja.md) | 認証鍵を使うときに実行中のエージェントへ追加するように、OpenSSHを構成する。 |
| [`Enable-WUUac`](commands/Enable-WUUac.ja.md) | ユーザーアカウント制御を有効にする。 |
| [`Enable-WUWebsiteAccessToLanguageList`](commands/Enable-WUWebsiteAccessToLanguageList.ja.md) | Webサイトによる言語リストへのアクセスを有効にする。 |
| [`Enable-WUWidgets`](commands/Enable-WUWidgets.ja.md) | Windowsウィジェットを有効にする。 |
| [`Enable-WUWindowsAutoLogon`](commands/Enable-WUWindowsAutoLogon.ja.md) | Windowsの自動ログオンを有効にする。 |
| [`Enable-WUWindowsHelloForBusiness`](commands/Enable-WUWindowsHelloForBusiness.ja.md) | Windows Hello for Businessを有効にする。 |
| [`Enable-WUWindowsMediaPlayerFirstUseDialogBoxes`](commands/Enable-WUWindowsMediaPlayerFirstUseDialogBoxes.ja.md) | Windows Media Playerの初回使用時のダイアログボックスを有効にする。 |
| [`Enable-WUWindowsSecurityAllNotifications`](commands/Enable-WUWindowsSecurityAllNotifications.ja.md) | Windowsセキュリティの全ての通知を有効にする。 |
| [`Enable-WUWindowsSecurityNonCriticalNotifications`](commands/Enable-WUWindowsSecurityNonCriticalNotifications.ja.md) | Windowsセキュリティの重要でない通知を有効にする。 |
| [`Enter-WUDockerContainer`](commands/Enter-WUDockerContainer.ja.md) | Dockerコンテナーで対話型のコマンドを実行する。 |
| [`Expand-WUArchive`](commands/Expand-WUArchive.ja.md) | アーカイブ又はその中の選択したエントリーを展開する。 |
| [`Export-WUChromeBookmark`](commands/Export-WUChromeBookmark.ja.md) | プロファイルディレクトリからChromeのブックマークをエクスポートする。 |
| [`Export-WUChromePreference`](commands/Export-WUChromePreference.ja.md) | プロファイルディレクトリからChromeの設定をエクスポートする。 |
| [`Export-WUChromeUserData`](commands/Export-WUChromeUserData.ja.md) | 一致するChromeのプロファイルのブックマーク及び設定をエクスポートする。 |
| [`Find-WUChromeProfile`](commands/Find-WUChromeProfile.ja.md) | 記録されているメールアドレスが一致するChromeのプロファイルを探す。 |
| [`Format-WUUsbDisk`](commands/Format-WUUsbDisk.ja.md) | USBディスクを消去し、一つのボリュームとしてフォーマットする。 |
| [`Get-Content`](commands/Get-Content.ja.md) | 既定のファイルエンコーディングをUTF-8としてコンテンツを取得する。 |
| [`Get-SystemArchitecture`](commands/Get-SystemArchitecture.ja.md) | Windowsのシステムアーキテクチャを取得する。 |
| [`Get-WUAndroidBuildToolVersion`](commands/Get-WUAndroidBuildToolVersion.ja.md) | Android SDK Build Toolsの安定版のバージョンを一覧表示する。 |
| [`Get-WUAndroidDevice`](commands/Get-WUAndroidDevice.ja.md) | 仮想デバイスの作成に使えるAndroidのハードウェアプロファイルのIDを取得する。 |
| [`Get-WUAndroidDeviceScreenshot`](commands/Get-WUAndroidDeviceScreenshot.ja.md) | AndroidデバイスからPNGのスクリーンショットを保存する。 |
| [`Get-WUAndroidEmulator`](commands/Get-WUAndroidEmulator.ja.md) | エミュレーターで起動できるAndroid仮想デバイスの名前を一覧表示する。 |
| [`Get-WUAndroidEmulatorPort`](commands/Get-WUAndroidEmulatorPort.ja.md) | 利用可能なAndroidエミュレーターのコンソールポートを取得する。 |
| [`Get-WUAndroidLog`](commands/Get-WUAndroidLog.ja.md) | Androidデバイスのログバッファーを読み取る。 |
| [`Get-WUAndroidSdkDirectory`](commands/Get-WUAndroidSdkDirectory.ja.md) | Android SDKが使うディレクトリを取得する。 |
| [`Get-WUAndroidSdkPlatformVersion`](commands/Get-WUAndroidSdkPlatformVersion.ja.md) | Android SDK Platformの安定版のバージョンを一覧表示する。 |
| [`Get-WUAndroidSystemImage`](commands/Get-WUAndroidSystemImage.ja.md) | 利用可能なAndroidのシステムイメージのパッケージを取得する。 |
| [`Get-WUChromeProfileEmail`](commands/Get-WUChromeProfileEmail.ja.md) | Chromeのプロファイルに記録されているメールアドレスを取得する。 |
| [`Get-WUDockerContainer`](commands/Get-WUDockerContainer.ja.md) | アクティブなDockerコンテキストのコンテナーを一覧表示する。 |
| [`Get-WUEnvironmentVariable`](commands/Get-WUEnvironmentVariable.ja.md) | Process、User又はMachineのスコープから環境変数の値を読み取る。 |
| [`Get-WUFileTreeWithContent`](commands/Get-WUFileTreeWithContent.ja.md) | ファイルツリーを一覧表示し、各ファイルのUTF-8のテキストの内容を読み取る。 |
| [`Get-WUFlutterSdkUrl`](commands/Get-WUFlutterSdkUrl.ja.md) | Windows用のFlutter SDKのダウンロードURLを取得する。 |
| [`Get-WUFlutterSdkVersion`](commands/Get-WUFlutterSdkVersion.ja.md) | Windows用のFlutter SDKのバージョンを一覧表示する。 |
| [`Get-WUGoVersion`](commands/Get-WUGoVersion.ja.md) | インストールできるGoのバージョンを一覧表示する。 |
| [`Get-WUHostName`](commands/Get-WUHostName.ja.md) | Windowsのコンピューター名を取得する。 |
| [`Get-WUJdkVersion`](commands/Get-WUJdkVersion.ja.md) | インストールできるEclipse Temurin JDKのバージョンを一覧表示する。 |
| [`Get-WUJfrogConfig`](commands/Get-WUJfrogConfig.ja.md) | JFrog CLIから接続プロファイルを取得する。 |
| [`Get-WUKeyboardRemapping`](commands/Get-WUKeyboardRemapping.ja.md) | 構成されているWindowsのキーボードのスキャンコードの割り当てを読み取る。 |
| [`Get-WUMicrosoftAccount`](commands/Get-WUMicrosoftAccount.ja.md) | Windowsに登録されているMicrosoftアカウントのIDを一覧表示する。 |
| [`Get-WUNodeJsVersion`](commands/Get-WUNodeJsVersion.ja.md) | インストールできるNode.js LTSのバージョンを一覧表示する。 |
| [`Get-WUPublicIPAddress`](commands/Get-WUPublicIPAddress.ja.md) | 選択したインターネット上のエンドポイントから見たパブリックIPアドレスを取得する。 |
| [`Get-WURegistryProperty`](commands/Get-WURegistryProperty.ja.md) | 名前付きのレジストリ値及びそのレジストリのデータ型を読み取る。 |
| [`Get-WURegistrySetting`](commands/Get-WURegistrySetting.ja.md) | Windowsのレジストリ設定の状態を取得する。 |
| [`Get-WURubyVersion`](commands/Get-WURubyVersion.ja.md) | インストールできるRubyInstaller with Devkitのバージョンを一覧表示する。 |
| [`Get-WURustVersion`](commands/Get-WURustVersion.ja.md) | Rustコンパイラーの安定版のバージョンを一覧表示する。 |
| [`Get-WUSshPrivateKeyFile`](commands/Get-WUSshPrivateKeyFile.ja.md) | サポートしているSSHの秘密鍵のヘッダーを持つファイルを一覧表示する。 |
| [`Get-WUStartupEntry`](commands/Get-WUStartupEntry.ja.md) | Windowsのスタートアップの項目を取得する。 |
| [`Get-WUUnusedPort`](commands/Get-WUUnusedPort.ja.md) | ローカルで利用可能なTCPポートを取得する。 |
| [`Get-WUUsbDevice`](commands/Get-WUUsbDevice.ja.md) | USBのストレージディスクを一覧表示する。 |
| [`Get-WUVisualStudioCodeExtension`](commands/Get-WUVisualStudioCodeExtension.ja.md) | インストールされているVisual Studio Codeの拡張機能を一覧表示する。 |
| [`Get-WUWindowsAutoLogon`](commands/Get-WUWindowsAutoLogon.ja.md) | Windowsの自動ログオンの構成を読み取る。 |
| [`Import-WUCertificateAuthority`](commands/Import-WUCertificateAuthority.ja.md) | 公開CA証明書をWindowsの信頼されたルートストアにインポートする。 |
| [`Import-WUDotEnv`](commands/Import-WUDotEnv.ja.md) | dotenvの代入を現在のPowerShellプロセスに読み込む。 |
| [`Install-WU7Zip`](commands/Install-WU7Zip.ja.md) | Windowsパッケージマネージャーで7-Zipをインストールする。 |
| [`Install-WU7ZipPowerShellModule`](commands/Install-WU7ZipPowerShellModule.ja.md) | PowerShellギャラリーから7Zip4Powershellをインストールする。 |
| [`Install-WUAdobeAcrobatReader`](commands/Install-WUAdobeAcrobatReader.ja.md) | WindowsパッケージマネージャーでAdobe Acrobat Readerをインストールする。 |
| [`Install-WUAltImeAhk`](commands/Install-WUAltImeAhk.ja.md) | alt-ime-ahkをインストールし、サインイン後に起動するように構成する。 |
| [`Install-WUAndroidBuildTool`](commands/Install-WUAndroidBuildTool.ja.md) | Android SDK Build Toolsのパッケージをインストールする。 |
| [`Install-WUAndroidCli`](commands/Install-WUAndroidCli.ja.md) | WindowsにAndroid CLIをインストールする。 |
| [`Install-WUAndroidCommandLineTool`](commands/Install-WUAndroidCommandLineTool.ja.md) | Android SDK Command-Line Toolsのパッケージをインストールする。 |
| [`Install-WUAndroidEmulator`](commands/Install-WUAndroidEmulator.ja.md) | Android Emulatorのパッケージがない場合又はバージョンを要求した場合に、そのパッケージをインストールする。 |
| [`Install-WUAndroidPlatformTool`](commands/Install-WUAndroidPlatformTool.ja.md) | Android Platform Toolsのパッケージがない場合又はバージョンを要求した場合に、そのパッケージをインストールする。 |
| [`Install-WUAndroidSdk`](commands/Install-WUAndroidSdk.ja.md) | Android CLI、SDK Platform、Build Tools、Platform Tools、Emulator及びCommand-Line Toolsをインストールする。 |
| [`Install-WUAndroidSdkPlatform`](commands/Install-WUAndroidSdkPlatform.ja.md) | APIレベルのAndroid SDK Platformのパッケージをインストールする。 |
| [`Install-WUAndroidStudio`](commands/Install-WUAndroidStudio.ja.md) | WindowsパッケージマネージャーでAndroid Studioをインストールする。 |
| [`Install-WUAntigravity`](commands/Install-WUAntigravity.ja.md) | WindowsパッケージマネージャーでAntigravityをインストールする。 |
| [`Install-WUAntigravityIde`](commands/Install-WUAntigravityIde.ja.md) | WindowsパッケージマネージャーでAntigravity IDEをインストールする。 |
| [`Install-WUAria2`](commands/Install-WUAria2.ja.md) | WindowsパッケージマネージャーでAria2をインストールする。 |
| [`Install-WUAutoHotkey`](commands/Install-WUAutoHotkey.ja.md) | WindowsパッケージマネージャーでAutoHotkeyをインストールする。 |
| [`Install-WUAutoruns`](commands/Install-WUAutoruns.ja.md) | WindowsパッケージマネージャーでAutorunsをインストールする。 |
| [`Install-WUBrave`](commands/Install-WUBrave.ja.md) | WindowsパッケージマネージャーでBraveをインストールする。 |
| [`Install-WUChatGpt`](commands/Install-WUChatGpt.ja.md) | WindowsパッケージマネージャーでChatGPTをインストールする。 |
| [`Install-WUChrome`](commands/Install-WUChrome.ja.md) | WindowsパッケージマネージャーでGoogle Chromeをインストールする。 |
| [`Install-WUChromeRemoteDesktopHost`](commands/Install-WUChromeRemoteDesktopHost.ja.md) | WindowsパッケージマネージャーでChromeリモートデスクトップのホストをインストールする。 |
| [`Install-WUChromium`](commands/Install-WUChromium.ja.md) | WindowsパッケージマネージャーでChromiumをインストールする。 |
| [`Install-WUCica`](commands/Install-WUCica.ja.md) | 現在のWindowsユーザーにCicaをインストールする。 |
| [`Install-WUClaudeCode`](commands/Install-WUClaudeCode.ja.md) | WindowsパッケージマネージャーでClaude Codeをインストールする。 |
| [`Install-WUClaudeDesktop`](commands/Install-WUClaudeDesktop.ja.md) | WindowsパッケージマネージャーでClaude Desktopをインストールする。 |
| [`Install-WUCodex`](commands/Install-WUCodex.ja.md) | WindowsパッケージマネージャーでCodex CLIをインストールする。 |
| [`Install-WUCopyQ`](commands/Install-WUCopyQ.ja.md) | WindowsパッケージマネージャーでCopyQをインストールする。 |
| [`Install-WUCrystalDiskInfo`](commands/Install-WUCrystalDiskInfo.ja.md) | WindowsパッケージマネージャーでCrystalDiskInfoをインストールする。 |
| [`Install-WUCrystalDiskMark`](commands/Install-WUCrystalDiskMark.ja.md) | WindowsパッケージマネージャーでCrystalDiskMarkをインストールする。 |
| [`Install-WUCuda`](commands/Install-WUCuda.ja.md) | WindowsパッケージマネージャーでNVIDIA CUDA Toolkitをインストールする。 |
| [`Install-WUCudnn`](commands/Install-WUCudnn.ja.md) | 選択したCUDA用のWindowsのcuDNNパッケージをインストールする。 |
| [`Install-WUCursor`](commands/Install-WUCursor.ja.md) | WindowsパッケージマネージャーでCursorをインストールする。 |
| [`Install-WUDiscord`](commands/Install-WUDiscord.ja.md) | WindowsパッケージマネージャーでDiscordをインストールする。 |
| [`Install-WUDotNetFrameworkDeveloperPack`](commands/Install-WUDotNetFrameworkDeveloperPack.ja.md) | Windowsパッケージマネージャーで.NET Framework Developer Packをインストールする。 |
| [`Install-WUDotNetSdk`](commands/Install-WUDotNetSdk.ja.md) | Windowsパッケージマネージャーで、選択したメジャーリリースの.NET SDKをインストールする。 |
| [`Install-WUDropbox`](commands/Install-WUDropbox.ja.md) | WindowsパッケージマネージャーでDropboxをインストールする。 |
| [`Install-WUEverything`](commands/Install-WUEverything.ja.md) | WindowsパッケージマネージャーでEverythingをインストールする。 |
| [`Install-WUEverythingCli`](commands/Install-WUEverythingCli.ja.md) | WindowsパッケージマネージャーでEverything CLIをインストールする。 |
| [`Install-WUExifTool`](commands/Install-WUExifTool.ja.md) | WindowsパッケージマネージャーでExifToolをインストールする。 |
| [`Install-WUExpressVpn`](commands/Install-WUExpressVpn.ja.md) | WindowsパッケージマネージャーでExpressVPNをインストールする。 |
| [`Install-WUFd`](commands/Install-WUFd.ja.md) | Windowsパッケージマネージャーでfdをインストールする。 |
| [`Install-WUFfmpeg`](commands/Install-WUFfmpeg.ja.md) | WindowsパッケージマネージャーでFFmpegをインストールする。 |
| [`Install-WUFirefox`](commands/Install-WUFirefox.ja.md) | WindowsパッケージマネージャーでFirefoxをインストールする。 |
| [`Install-WUFlaUInspect`](commands/Install-WUFlaUInspect.ja.md) | WindowsパッケージマネージャーでFlaUInspectをインストールする。 |
| [`Install-WUFlowLauncher`](commands/Install-WUFlowLauncher.ja.md) | WindowsパッケージマネージャーでFlow Launcherをインストールする。 |
| [`Install-WUFlutterSdk`](commands/Install-WUFlutterSdk.ja.md) | WindowsにFlutter SDKをインストールする。 |
| [`Install-WUFoobar2000`](commands/Install-WUFoobar2000.ja.md) | Windowsパッケージマネージャーでfoobar2000をインストールする。 |
| [`Install-WUFoobar2000EncoderPack`](commands/Install-WUFoobar2000EncoderPack.ja.md) | Windowsパッケージマネージャーでfoobar2000 Encoder Packをインストールする。 |
| [`Install-WUGimp`](commands/Install-WUGimp.ja.md) | WindowsパッケージマネージャーでGIMPをインストールする。 |
| [`Install-WUGit`](commands/Install-WUGit.ja.md) | Gitのコマンドが利用できない場合に、Git for Windowsをインストールする。 |
| [`Install-WUGitCredentialManager`](commands/Install-WUGitCredentialManager.ja.md) | 現在のユーザーにGit Credential Managerをインストールする。 |
| [`Install-WUGitHubCli`](commands/Install-WUGitHubCli.ja.md) | WindowsパッケージマネージャーでGitHub CLIをインストールする。 |
| [`Install-WUGitVersion`](commands/Install-WUGitVersion.ja.md) | WindowsパッケージマネージャーでGitVersionをインストールする。 |
| [`Install-WUGmic`](commands/Install-WUGmic.ja.md) | GIMP用のG&#39;MICプラグインをインストールする。 |
| [`Install-WUGo`](commands/Install-WUGo.ja.md) | WindowsパッケージマネージャーでGoをインストールする。 |
| [`Install-WUGoogleDrive`](commands/Install-WUGoogleDrive.ja.md) | WindowsパッケージマネージャーでGoogleドライブをインストールする。 |
| [`Install-WUGoogleJapaneseInput`](commands/Install-WUGoogleJapaneseInput.ja.md) | WindowsパッケージマネージャーでGoogle日本語入力をインストールする。 |
| [`Install-WUGraphviz`](commands/Install-WUGraphviz.ja.md) | WindowsパッケージマネージャーでGraphvizをインストールする。 |
| [`Install-WUHwInfo`](commands/Install-WUHwInfo.ja.md) | WindowsパッケージマネージャーでHWiNFOをインストールする。 |
| [`Install-WUImageMagick`](commands/Install-WUImageMagick.ja.md) | WindowsパッケージマネージャーでImageMagickをインストールする。 |
| [`Install-WUJDownloader`](commands/Install-WUJDownloader.ja.md) | WindowsパッケージマネージャーでJDownloaderをインストールする。 |
| [`Install-WUJdk`](commands/Install-WUJdk.ja.md) | WindowsパッケージマネージャーでTemurin JDKをインストールする。 |
| [`Install-WUKLiteCodecPack`](commands/Install-WUKLiteCodecPack.ja.md) | WindowsパッケージマネージャーでK-Lite Codec Packをインストールする。 |
| [`Install-WULine`](commands/Install-WULine.ja.md) | Microsoft StoreからLINE Desktopをインストールする。 |
| [`Install-WUMediaCreationTool`](commands/Install-WUMediaCreationTool.ja.md) | Windowsパッケージマネージャーでメディア作成ツールをインストールする。 |
| [`Install-WUMegaSync`](commands/Install-WUMegaSync.ja.md) | WindowsパッケージマネージャーでMEGAsyncをインストールする。 |
| [`Install-WUMicrosoftOffice`](commands/Install-WUMicrosoftOffice.ja.md) | Microsoft 365 Apps、又はOffice展開ツールの構成を指定したOfficeをインストールする。 |
| [`Install-WUMicrosoftTeams`](commands/Install-WUMicrosoftTeams.ja.md) | WindowsパッケージマネージャーでMicrosoft Teamsをインストールする。 |
| [`Install-WUMonaspace`](commands/Install-WUMonaspace.ja.md) | 現在のユーザーにMonaspaceの可変フォントをインストールする。 |
| [`Install-WUMpvNet`](commands/Install-WUMpvNet.ja.md) | Windowsパッケージマネージャーでmpv.netをインストールする。 |
| [`Install-WUNeeView`](commands/Install-WUNeeView.ja.md) | WindowsパッケージマネージャーでNeeViewをインストールする。 |
| [`Install-WUNodeJs`](commands/Install-WUNodeJs.ja.md) | WindowsパッケージマネージャーでNode.jsをインストールする。 |
| [`Install-WUNordVpn`](commands/Install-WUNordVpn.ja.md) | WindowsパッケージマネージャーでNordVPNをインストールする。 |
| [`Install-WUNotoSansJp`](commands/Install-WUNotoSansJp.ja.md) | 現在のユーザーにNoto Sans JPの可変フォントをインストールする。 |
| [`Install-WUNotoSansMonoCjkJp`](commands/Install-WUNotoSansMonoCjkJp.ja.md) | 現在のWindowsユーザーにNoto Sans Mono CJK JPをインストールする。 |
| [`Install-WUNotoSerifJp`](commands/Install-WUNotoSerifJp.ja.md) | 現在のユーザーにNoto Serif JPの可変フォントをインストールする。 |
| [`Install-WUNuGet`](commands/Install-WUNuGet.ja.md) | WindowsパッケージマネージャーでNuGetをインストールする。 |
| [`Install-WUObsStudio`](commands/Install-WUObsStudio.ja.md) | WindowsパッケージマネージャーでOBS Studioをインストールする。 |
| [`Install-WUOneDrive`](commands/Install-WUOneDrive.ja.md) | WindowsパッケージマネージャーでOneDriveをインストールする。 |
| [`Install-WUOpenCode`](commands/Install-WUOpenCode.ja.md) | WindowsパッケージマネージャーでOpenCodeをインストールする。 |
| [`Install-WUOpenSshServer`](commands/Install-WUOpenSshServer.ja.md) | Windowsのオプション機能のOpenSSHサーバーをインストールする。 |
| [`Install-WUOpenSsl`](commands/Install-WUOpenSsl.ja.md) | WindowsパッケージマネージャーでOpenSSLをインストールする。 |
| [`Install-WUPSScriptAnalyzer`](commands/Install-WUPSScriptAnalyzer.ja.md) | PowerShellギャラリーからPSScriptAnalyzerをインストールする。 |
| [`Install-WUPSWindowsUpdate`](commands/Install-WUPSWindowsUpdate.ja.md) | PowerShellギャラリーからPSWindowsUpdateをインストールする。 |
| [`Install-WUPhraseExpress`](commands/Install-WUPhraseExpress.ja.md) | WindowsパッケージマネージャーでPhraseExpressをインストールする。 |
| [`Install-WUPicView`](commands/Install-WUPicView.ja.md) | 画像ビューアーのPicViewをインストールする。 |
| [`Install-WUPipx`](commands/Install-WUPipx.ja.md) | 既存のPythonのインストールにpipxをインストールする。 |
| [`Install-WUPlantUml`](commands/Install-WUPlantUml.ja.md) | PlantUMLのjarファイル及びWindowsのコマンドラッパーをインストールする。 |
| [`Install-WUPnpm`](commands/Install-WUPnpm.ja.md) | Windowsパッケージマネージャーでpnpmをインストールする。 |
| [`Install-WUPostgreSql`](commands/Install-WUPostgreSql.ja.md) | WindowsパッケージマネージャーでPostgreSQLをインストールする。 |
| [`Install-WUPowerShell`](commands/Install-WUPowerShell.ja.md) | WindowsパッケージマネージャーでPowerShellをインストールする。 |
| [`Install-WUPython`](commands/Install-WUPython.ja.md) | WindowsパッケージマネージャーでPythonをインストールする。 |
| [`Install-WUQBittorrent`](commands/Install-WUQBittorrent.ja.md) | WindowsパッケージマネージャーでqBittorrentをインストールする。 |
| [`Install-WUQmkCli`](commands/Install-WUQmkCli.ja.md) | WindowsのQMK MSYS環境及びQMK CLIをインストールする。 |
| [`Install-WUQmkToolbox`](commands/Install-WUQmkToolbox.ja.md) | WindowsパッケージマネージャーでQMK Toolboxをインストールする。 |
| [`Install-WURancherDesktop`](commands/Install-WURancherDesktop.ja.md) | WindowsパッケージマネージャーでRancher Desktopをインストールする。 |
| [`Install-WURevoUninstaller`](commands/Install-WURevoUninstaller.ja.md) | WindowsパッケージマネージャーでRevo Uninstallerをインストールする。 |
| [`Install-WURipgrep`](commands/Install-WURipgrep.ja.md) | Windowsパッケージマネージャーでripgrepをインストールする。 |
| [`Install-WURuby`](commands/Install-WURuby.ja.md) | WindowsパッケージマネージャーでRubyをインストールする。 |
| [`Install-WURufus`](commands/Install-WURufus.ja.md) | WindowsパッケージマネージャーでRufusをインストールする。 |
| [`Install-WURust`](commands/Install-WURust.ja.md) | WindowsパッケージマネージャーでRustをインストールする。 |
| [`Install-WUShellCheck`](commands/Install-WUShellCheck.ja.md) | WindowsパッケージマネージャーでShellCheckをインストールする。 |
| [`Install-WUShfmt`](commands/Install-WUShfmt.ja.md) | Windowsパッケージマネージャーでshfmtをインストールする。 |
| [`Install-WUSlack`](commands/Install-WUSlack.ja.md) | WindowsパッケージマネージャーでSlackをインストールする。 |
| [`Install-WUSourceHanMono`](commands/Install-WUSourceHanMono.ja.md) | 現在のWindowsユーザーにSource Han Monoのフォントコレクションをインストールする。 |
| [`Install-WUSourceTree`](commands/Install-WUSourceTree.ja.md) | WindowsパッケージマネージャーでSourcetreeをインストールする。 |
| [`Install-WUSpacedrive`](commands/Install-WUSpacedrive.ja.md) | WindowsパッケージマネージャーでSpacedriveをインストールする。 |
| [`Install-WUSqlite`](commands/Install-WUSqlite.ja.md) | WindowsパッケージマネージャーでSQLiteをインストールする。 |
| [`Install-WUSystemInformer`](commands/Install-WUSystemInformer.ja.md) | WindowsパッケージマネージャーでSystem Informerをインストールする。 |
| [`Install-WUThunderbird`](commands/Install-WUThunderbird.ja.md) | WindowsパッケージマネージャーでThunderbirdをインストールする。 |
| [`Install-WUTorBrowser`](commands/Install-WUTorBrowser.ja.md) | WindowsパッケージマネージャーでTor Browserをインストールする。 |
| [`Install-WUTortoiseSvn`](commands/Install-WUTortoiseSvn.ja.md) | WindowsパッケージマネージャーでTortoiseSVNをインストールする。 |
| [`Install-WUUdevGothic`](commands/Install-WUUdevGothic.ja.md) | 現在のWindowsユーザーにUDEV Gothicをインストールする。 |
| [`Install-WUUeli`](commands/Install-WUUeli.ja.md) | Windowsパッケージマネージャーでueliをインストールする。 |
| [`Install-WUVisualStudioBuildTools`](commands/Install-WUVisualStudioBuildTools.ja.md) | 選択したワークロードでVisual Studio Build Toolsをインストールする。 |
| [`Install-WUVisualStudioCode`](commands/Install-WUVisualStudioCode.ja.md) | WindowsパッケージマネージャーでVisual Studio Codeをインストールする。 |
| [`Install-WUVisualStudioCommunity`](commands/Install-WUVisualStudioCommunity.ja.md) | 選択したワークロードでVisual Studio Communityをインストールする。 |
| [`Install-WUWaifu2xExtensionGui`](commands/Install-WUWaifu2xExtensionGui.ja.md) | Waifu2x-Extension-GUIのポータブル版の最新の安定版リリースをインストールする。 |
| [`Install-WUWebex`](commands/Install-WUWebex.ja.md) | WindowsパッケージマネージャーでWebexをインストールする。 |
| [`Install-WUWinRar`](commands/Install-WUWinRar.ja.md) | WindowsパッケージマネージャーでWinRARをインストールする。 |
| [`Install-WUWinScp`](commands/Install-WUWinScp.ja.md) | WindowsパッケージマネージャーでWinSCPをインストールする。 |
| [`Install-WUWindowsUpdate`](commands/Install-WUWindowsUpdate.ja.md) | 選択した分類のWindowsの更新プログラムを、再起動せずにインストールする。 |
| [`Install-WUWingetPackage`](commands/Install-WUWingetPackage.ja.md) | Windowsパッケージマネージャーで、正確に指定したパッケージをインストールする。 |
| [`Install-WUWireshark`](commands/Install-WUWireshark.ja.md) | WindowsパッケージマネージャーでWiresharkをインストールする。 |
| [`Install-WUZoom`](commands/Install-WUZoom.ja.md) | WindowsパッケージマネージャーでZoomをインストールする。 |
| [`Invoke-WUDefaultBrowserDownload`](commands/Invoke-WUDefaultBrowserDownload.ja.md) | 既定のブラウザーでファイルをダウンロードする。 |
| [`Invoke-WUGitBranchCreate`](commands/Invoke-WUGitBranchCreate.ja.md) | 指定したリビジョンにローカルのGitブランチを作成する。 |
| [`Invoke-WUGitBranchCurrent`](commands/Invoke-WUGitBranchCurrent.ja.md) | 現在のGitのブランチ名を取得する。 |
| [`Invoke-WUGitBranchList`](commands/Invoke-WUGitBranchList.ja.md) | ローカル及びリモート追跡のGitブランチを一覧表示する。 |
| [`Invoke-WUGitCherryPick`](commands/Invoke-WUGitCherryPick.ja.md) | 指定したGitのコミットをフェッチして適用する。 |
| [`Invoke-WUGitCherryPickAbort`](commands/Invoke-WUGitCherryPickAbort.ja.md) | 進行中のチェリーピックを中止する。 |
| [`Invoke-WUGitCherryPickContinue`](commands/Invoke-WUGitCherryPickContinue.ja.md) | 進行中のチェリーピックを続行する。 |
| [`Invoke-WUGitCloneShallow`](commands/Invoke-WUGitCloneShallow.ja.md) | 履歴を制限してGitリポジトリをクローンする。 |
| [`Invoke-WUGitCommitAmend`](commands/Invoke-WUGitCommitAmend.ja.md) | 最新のGitのコミットを、メッセージを変えずに修正する。 |
| [`Invoke-WUGitCommitCreate`](commands/Invoke-WUGitCommitCreate.ja.md) | 指定したメッセージでGitのコミットを作成する。 |
| [`Invoke-WUGitCommitDiscard`](commands/Invoke-WUGitCommitDiscard.ja.md) | インデックス及び作業ツリーの選択したパスをHEADの状態に戻す。 |
| [`Invoke-WUGitCommitEdit`](commands/Invoke-WUGitCommitEdit.ja.md) | 選択した一つのGitのコミットで一時停止する対話型のリベースを開始する。 |
| [`Invoke-WUGitCommitPatch`](commands/Invoke-WUGitCommitPatch.ja.md) | Gitのコミットが加えたパッチを表示する。 |
| [`Invoke-WUGitCommitRevert`](commands/Invoke-WUGitCommitRevert.ja.md) | Gitのコミットを打ち消す。 |
| [`Invoke-WUGitCommitRevertWithoutCommit`](commands/Invoke-WUGitCommitRevertWithoutCommit.ja.md) | Gitのコミットを打ち消し、結果をステージした状態で残す。 |
| [`Invoke-WUGitCommitUncommit`](commands/Invoke-WUGitCommitUncommit.ja.md) | HEADを一つ前のコミットに戻し、変更はステージした状態で残す。 |
| [`Invoke-WUGitConfigEnableOriginAllFetch`](commands/Invoke-WUGitConfigEnableOriginAllFetch.ja.md) | 全てのリモートブランチをフェッチするようにoriginを構成する。 |
| [`Invoke-WUGitConfigEnablePruneFetch`](commands/Invoke-WUGitConfigEnablePruneFetch.ja.md) | 古くなったリモート追跡参照の自動的な削除を有効にする。 |
| [`Invoke-WUGitConfigEnableRebaseOnPull`](commands/Invoke-WUGitConfigEnableRebaseOnPull.ja.md) | Gitが上流の変更をプルするときのリベースを有効にする。 |
| [`Invoke-WUGitConfigSetDefaultBranch`](commands/Invoke-WUGitConfigSetDefaultBranch.ja.md) | 新しいGitリポジトリの既定のブランチ名を設定する。 |
| [`Invoke-WUGitConfigSetEmail`](commands/Invoke-WUGitConfigSetEmail.ja.md) | Gitのコミットに記録するメールアドレスを設定する。 |
| [`Invoke-WUGitConfigSetHttpBuffer`](commands/Invoke-WUGitConfigSetHttpBuffer.ja.md) | GitのHTTP要求のバッファーサイズをバイト単位で設定する。 |
| [`Invoke-WUGitConfigSetUsername`](commands/Invoke-WUGitConfigSetUsername.ja.md) | Gitのコミットに記録する作成者名を設定する。 |
| [`Invoke-WUGitConfigUseCredentialManager`](commands/Invoke-WUGitConfigUseCredentialManager.ja.md) | Git Credential ManagerをGitのグローバルな資格情報ヘルパーとして選択する。 |
| [`Invoke-WUGitCredentialManagerConfigure`](commands/Invoke-WUGitCredentialManagerConfigure.ja.md) | Git Credential Managerを構成する。 |
| [`Invoke-WUGitCredentialsRemove`](commands/Invoke-WUGitCredentialsRemove.ja.md) | 保存されているHTTPSのGitの資格情報を、構成されている資格情報ヘルパーから削除する。 |
| [`Invoke-WUGitDiffFiles`](commands/Invoke-WUGitDiffFiles.ja.md) | リビジョンの範囲又は最新のコミットで変更されたGitのパスを一覧表示する。 |
| [`Invoke-WUGitDiffPatch`](commands/Invoke-WUGitDiffPatch.ja.md) | リビジョンの範囲又は最新のコミットのGitのパッチを表示する。 |
| [`Invoke-WUGitDiffUncommittedFiles`](commands/Invoke-WUGitDiffUncommittedFiles.ja.md) | コミットしていない追跡対象の変更で変更されたGitのパスを一覧表示する。 |
| [`Invoke-WUGitDiffUncommittedPatch`](commands/Invoke-WUGitDiffUncommittedPatch.ja.md) | コミットしていない追跡対象の変更のGitのパッチを表示する。 |
| [`Invoke-WUGitFetch`](commands/Invoke-WUGitFetch.ja.md) | リモートのGitの参照をフェッチする。 |
| [`Invoke-WUGitFetchUnshallow`](commands/Invoke-WUGitFetchUnshallow.ja.md) | シャロークローンしたGitリポジトリの残りの履歴をフェッチする。 |
| [`Invoke-WUGitGlobalIgnoreAdd`](commands/Invoke-WUGitGlobalIgnoreAdd.ja.md) | 全てのリポジトリで共有するGitの無視ファイルにパターンを追加する。 |
| [`Invoke-WUGitPullBase`](commands/Invoke-WUGitPullBase.ja.md) | 基準のブランチを早送りし、元のブランチをその上にリベースする。 |
| [`Invoke-WUGitPullRebase`](commands/Invoke-WUGitPullRebase.ja.md) | リモートの変更を、リベースして現在のブランチにプルする。 |
| [`Invoke-WUGitPush`](commands/Invoke-WUGitPush.ja.md) | Gitのブランチをリモートにプッシュする。 |
| [`Invoke-WUGitPushForceWithLease`](commands/Invoke-WUGitPushForceWithLease.ja.md) | 記録されているリモートの状態を確認するリースを付けて、Gitのブランチをプッシュする。 |
| [`Invoke-WUGitRebaseAbort`](commands/Invoke-WUGitRebaseAbort.ja.md) | 進行中のリベースを中止する。 |
| [`Invoke-WUGitRebaseBase`](commands/Invoke-WUGitRebaseBase.ja.md) | ローカルの基準のブランチを、対応するリモートブランチの上にリベースする。 |
| [`Invoke-WUGitRebaseContinue`](commands/Invoke-WUGitRebaseContinue.ja.md) | 進行中のリベースを続行する。 |
| [`Invoke-WUGitRemoteDeleteBranch`](commands/Invoke-WUGitRemoteDeleteBranch.ja.md) | Gitのリモートにあるブランチを削除する。 |
| [`Invoke-WUGitReset`](commands/Invoke-WUGitReset.ja.md) | 選択したモードで、Gitを指定したリビジョンにリセットする。 |
| [`Invoke-WUGitResetRemote`](commands/Invoke-WUGitResetRemote.ja.md) | 現在のGitのブランチを、リモートの同じブランチにリセットする。 |
| [`Invoke-WUGitStashDrop`](commands/Invoke-WUGitStashDrop.ja.md) | Gitのスタッシュを削除する。 |
| [`Invoke-WUGitStashList`](commands/Invoke-WUGitStashList.ja.md) | Gitのスタッシュの項目を一覧表示する。 |
| [`Invoke-WUGitStashPatch`](commands/Invoke-WUGitStashPatch.ja.md) | Gitのスタッシュに保存されているパッチを表示する。 |
| [`Invoke-WUGitStashPop`](commands/Invoke-WUGitStashPop.ja.md) | Gitのスタッシュを適用して削除する。 |
| [`Invoke-WUGitStashPush`](commands/Invoke-WUGitStashPush.ja.md) | 追跡対象の変更及び追跡対象外の変更をGitのスタッシュに保存する。 |
| [`Invoke-WUGitSubmoduleUpdate`](commands/Invoke-WUGitSubmoduleUpdate.ja.md) | 選択したGitのサブモジュールを初期化して更新する。 |
| [`Invoke-WUHttpFileDownload`](commands/Invoke-WUHttpFileDownload.ja.md) | 自動的に再開しながら、HTTPでファイルをダウンロードする。 |
| [`Invoke-WUNativeCommand`](commands/Invoke-WUNativeCommand.ja.md) | ネイティブの実行可能ファイル又はバッチコマンドを実行し、終了状態を返す。 |
| [`Join-WUUri`](commands/Join-WUUri.ja.md) | 基準のURIに対して相対URIを解決する。 |
| [`Merge-WUDirectory`](commands/Merge-WUDirectory.ja.md) | ディレクトリツリーをコピー先のディレクトリにコピーする。 |
| [`New-WUAndroidEmulator`](commands/New-WUAndroidEmulator.ja.md) | 既定では利用可能な最新のPixelを使って、Android仮想デバイスを作成する。 |
| [`New-WUBootableUsbDisk`](commands/New-WUBootableUsbDisk.ja.md) | ISOイメージをUSBディスクに書き込み、UEFIのブートメディアを作成する。 |
| [`New-WUCmdArgument`](commands/New-WUCmdArgument.ja.md) | Windowsのバッチコマンド用のcmd.exeの引数文字列を作成する。 |
| [`New-WURandomString`](commands/New-WURandomString.ja.md) | 暗号論的に安全な乱数で文字列を作成する。 |
| [`New-WUSshKey`](commands/New-WUSshKey.ja.md) | WindowsのOpenSSHでSSHキーを作成する。 |
| [`New-WUTimestampDirectory`](commands/New-WUTimestampDirectory.ja.md) | 現在のローカルの日時を名前にしたディレクトリを作成する。 |
| [`Out-File`](commands/Out-File.ja.md) | 既定でBOMなしのUTF-8及びLFを使って、書式設定した出力を送る。 |
| [`Register-WUStartupEntry`](commands/Register-WUStartupEntry.ja.md) | Windowsのスタートアップの項目を登録する。 |
| [`Remove-WUAndroidEmulator`](commands/Remove-WUAndroidEmulator.ja.md) | Android SDKから仮想デバイスを削除する。 |
| [`Remove-WUBrokenArchive`](commands/Remove-WUBrokenArchive.ja.md) | 整合性のエラーが確認されたアーカイブを削除する。 |
| [`Remove-WUDockerContainer`](commands/Remove-WUDockerContainer.ja.md) | 選択したDockerのコンテナーを削除する。 |
| [`Remove-WUDockerVolume`](commands/Remove-WUDockerVolume.ja.md) | 選択したDockerのボリュームを削除する。 |
| [`Remove-WUEnvironmentVariable`](commands/Remove-WUEnvironmentVariable.ja.md) | 選択したProcess、User又はMachineのスコープから環境変数を削除する。 |
| [`Remove-WUJfrogConfig`](commands/Remove-WUJfrogConfig.ja.md) | 指定したJFrog CLIのプロファイル又は全てのプロファイルを削除する。 |
| [`Remove-WUKeyboardRemapping`](commands/Remove-WUKeyboardRemapping.ja.md) | Windowsのキーボードのスキャンコードの割り当てを削除する。 |
| [`Remove-WUPathEnvironmentVariable`](commands/Remove-WUPathEnvironmentVariable.ja.md) | Process、User又はMachineのPATHの値から、選択した項目を削除する。 |
| [`Remove-WURegistryProperty`](commands/Remove-WURegistryProperty.ja.md) | レジストリのプロパティを削除する。 |
| [`Remove-WUVisualStudioCodeUserData`](commands/Remove-WUVisualStudioCodeUserData.ja.md) | Visual Studio Codeの現在のユーザーのデータディレクトリを削除する。 |
| [`Repair-WUUsbDisk`](commands/Repair-WUUsbDisk.ja.md) | オフライン又は読み取り専用のUSBディスクを、再びアクセスできるようにする。 |
| [`Repair-WUUsbFileSystem`](commands/Repair-WUUsbFileSystem.ja.md) | USBボリュームのファイルシステムをスキャン又は修復する。 |
| [`Resolve-WUPath`](commands/Resolve-WUPath.ja.md) | PowerShellのパスを解決し、必要に応じて結果が一つであることを強制する。 |
| [`Resolve-WUPathFromParameterSet`](commands/Resolve-WUPathFromParameterSet.ja.md) | パラメーターセットで選択したパスを解決する。 |
| [`Restart-WUAndroidAdbServer`](commands/Restart-WUAndroidAdbServer.ja.md) | Android Debug Bridgeのサーバーを再起動する。 |
| [`Restart-WUAndroidDevice`](commands/Restart-WUAndroidDevice.ja.md) | Androidデバイスを再起動する。 |
| [`Select-WUBoundParameter`](commands/Select-WUBoundParameter.ja.md) | バインドされたパラメーターの辞書から、名前を指定した項目を選択する。 |
| [`Select-WUUsbPartition`](commands/Select-WUUsbPartition.ja.md) | USBディスク上のパーティションを選択する。 |
| [`Set-Content`](commands/Set-Content.ja.md) | 既定でBOMなしのUTF-8及びLFを使って、コンテンツを置き換える。 |
| [`Set-WUAdvertisingIdMode`](commands/Set-WUAdvertisingIdMode.ja.md) | Windowsの広告IDのポリシーを、既定又は無効のモードに設定する。 |
| [`Set-WUAndroidDefaultDevice`](commands/Set-WUAndroidDefaultDevice.ja.md) | 現在のプロセスでADBが使うAndroidデバイスを設定する。 |
| [`Set-WUCurlCertificate`](commands/Set-WUCurlCertificate.ja.md) | CURL_CA_BUNDLEを使って、curl用のPEMの証明書バンドルを設定する。 |
| [`Set-WUEnvironmentVariable`](commands/Set-WUEnvironmentVariable.ja.md) | 選択したProcess、User又はMachineのスコープに環境変数を設定する。 |
| [`Set-WUExplorerFileExtensions`](commands/Set-WUExplorerFileExtensions.ja.md) | エクスプローラーでファイルの拡張子を表示するかを設定する。 |
| [`Set-WUExplorerHiddenFiles`](commands/Set-WUExplorerHiddenFiles.ja.md) | エクスプローラーで隠しファイルを表示するかを設定する。 |
| [`Set-WUFlutterSdkVersion`](commands/Set-WUFlutterSdkVersion.ja.md) | ディレクトリを指定して、インストール済みのFlutter SDKを選択する。 |
| [`Set-WUGoogleDns`](commands/Set-WUGoogleDns.ja.md) | 選択したネットワークインターフェイスにGoogle Public DNSを設定する。 |
| [`Set-WUGoogleJapaneseInputHalfWidthSpace`](commands/Set-WUGoogleJapaneseInputHalfWidthSpace.ja.md) | Google日本語入力のスペースの文字幅を設定する。 |
| [`Set-WUGoogleJapaneseInputKeymap`](commands/Set-WUGoogleJapaneseInputKeymap.ja.md) | Google日本語入力が使うキー設定を選択する。 |
| [`Set-WUHostName`](commands/Set-WUHostName.ja.md) | ローカルのWindowsのコンピューター名を変更する。 |
| [`Set-WUJapaneseImeHalfWidthInput`](commands/Set-WUJapaneseImeHalfWidthInput.ja.md) | Microsoft IMEのスペース、数字及び英字の入力を半角にする。 |
| [`Set-WUJapaneseKeyboardLayout`](commands/Set-WUJapaneseKeyboardLayout.ja.md) | 日本語のMicrosoft IMEで使う物理的なキーボードの配列を設定する。 |
| [`Set-WUJavaExtraCaCertificate`](commands/Set-WUJavaExtraCaCertificate.ja.md) | 追加のCA証明書をJAVA_HOMEのトラストストアにインポートし、JAVA_TOOL_OPTIONSを構成する。 |
| [`Set-WUJdkVersion`](commands/Set-WUJdkVersion.ja.md) | ディレクトリを指定して、インストール済みのJDKを選択する。 |
| [`Set-WUKeyboardRemapping`](commands/Set-WUKeyboardRemapping.ja.md) | Windowsのキーボードのスキャンコードの割り当てを設定する。 |
| [`Set-WUKeyboardRepeat`](commands/Set-WUKeyboardRepeat.ja.md) | Windowsのキーボードのリピート開始までの時間及びリピートの速度を設定する。 |
| [`Set-WUNativeCommandEncoding`](commands/Set-WUNativeCommandEncoding.ja.md) | ネイティブコマンドの入出力のエンコーディングをUTF-8に設定する。 |
| [`Set-WUNodeExtraCaCertificate`](commands/Set-WUNodeExtraCaCertificate.ja.md) | Node.jsの追加のCA証明書の環境変数を設定する。 |
| [`Set-WUPnpmStoreDirectory`](commands/Set-WUPnpmStoreDirectory.ja.md) | ユーザー又はプロジェクトのpnpmのストアの場所を設定する。 |
| [`Set-WUPointerSpeed`](commands/Set-WUPointerSpeed.ja.md) | マウス又は高精度タッチパッドのWindowsのポインターの速度を設定する。 |
| [`Set-WUProgressPreference`](commands/Set-WUProgressPreference.ja.md) | 現在のPowerShellのセッションの進行状況の設定を設定する。 |
| [`Set-WURegistryProperty`](commands/Set-WURegistryProperty.ja.md) | レジストリのプロパティを設定する。 |
| [`Set-WURubyVersion`](commands/Set-WURubyVersion.ja.md) | ディレクトリを指定して、インストール済みのRubyを選択する。 |
| [`Set-WUSshConfig`](commands/Set-WUSshConfig.ja.md) | ホストに、サポートしているSSHのオプションを一つ設定する。 |
| [`Set-WUStaticIPAddress`](commands/Set-WUStaticIPAddress.ja.md) | Windowsのネットワークインターフェイスに静的なIPv4アドレスを割り当てる。 |
| [`Set-WUTaskbarAlignment`](commands/Set-WUTaskbarAlignment.ja.md) | Windows 11のタスクバーの配置を設定する。 |
| [`Set-WUTaskbarSearchMode`](commands/Set-WUTaskbarSearchMode.ja.md) | Windows 11のタスクバーの検索の表示方法を設定する。 |
| [`Set-WUWheelScrollLines`](commands/Set-WUWheelScrollLines.ja.md) | マウスホイールの1段階あたりの行数を設定する。 |
| [`Set-WUWindowsAnimation`](commands/Set-WUWindowsAnimation.ja.md) | Windowsのアプリケーションのクライアント領域のアニメーションを設定する。 |
| [`Set-WUWindowsUpdateNotificationLevel`](commands/Set-WUWindowsUpdateNotificationLevel.ja.md) | Windows Updateの通知レベルを設定する。 |
| [`Split-WUNewLine`](commands/Split-WUNewLine.ja.md) | LF又はCRLFの改行で、テキストを行に分割する。 |
| [`Start-WUAndroidAdbServer`](commands/Start-WUAndroidAdbServer.ja.md) | Android Debug Bridgeのサーバーを開始する。 |
| [`Start-WUAndroidEmulator`](commands/Start-WUAndroidEmulator.ja.md) | 一つ以上のローカルのAndroid仮想デバイスを起動する。 |
| [`Start-WUAndroidScreenCapture`](commands/Start-WUAndroidScreenCapture.ja.md) | 一定の間隔でAndroidのスクリーンショットを保存する。 |
| [`Start-WUDockerContainer`](commands/Start-WUDockerContainer.ja.md) | Dockerのコンテナーを開始する。 |
| [`Start-WUHostPacketCapture`](commands/Start-WUHostPacketCapture.ja.md) | 選択したホストについて、ローカルのWindowsのネットワークトラフィックをキャプチャする。 |
| [`Start-WUPSScriptAsAdmin`](commands/Start-WUPSScriptAsAdmin.ja.md) | PowerShellスクリプトを管理者として開始する。 |
| [`Stop-WUAndroidAdbServer`](commands/Stop-WUAndroidAdbServer.ja.md) | Android Debug Bridgeのサーバーを停止する。 |
| [`Stop-WUAndroidEmulator`](commands/Stop-WUAndroidEmulator.ja.md) | ADBのシリアル番号を指定して、実行中のAndroidエミュレーターを停止する。 |
| [`Stop-WUDockerContainer`](commands/Stop-WUDockerContainer.ja.md) | 選択したDockerのコンテナーを停止する。 |
| [`Test-WUAndroidEmulatorPort`](commands/Test-WUAndroidEmulatorPort.ja.md) | Androidエミュレーターのコンソールポートが利用可能かをテストする。 |
| [`Test-WUArchive`](commands/Test-WUArchive.ja.md) | アーカイブファイルの整合性をテストする。 |
| [`Test-WUCommand`](commands/Test-WUCommand.ja.md) | コマンドが利用可能かをテストする。 |
| [`Test-WUNewWindowsFeatureUpdate`](commands/Test-WUNewWindowsFeatureUpdate.ja.md) | Windows UpdateがWindows 11の機能更新プログラムを提供しているかを確認する。 |
| [`Test-WUPSScript`](commands/Test-WUPSScript.ja.md) | PowerShellスクリプトの構文をテストする。 |
| [`Test-WUPathProperty`](commands/Test-WUPathProperty.ja.md) | PowerShellのパスが存在し、省略可能な項目の種類の要件に一致するかをテストする。 |
| [`Unregister-WUStartupEntry`](commands/Unregister-WUStartupEntry.ja.md) | Windowsのスタートアップの項目の登録を解除する。 |
| [`Update-WUProcessEnvironment`](commands/Update-WUProcessEnvironment.ja.md) | Machine及びUserの環境変数を、現在のPowerShellのプロセスに読み込み直す。 |
| [`Update-WUSshConfig`](commands/Update-WUSshConfig.ja.md) | 管理しているSSHクライアントのホストの項目を更新する。 |
| [`Wait-WUAndroidDevice`](commands/Wait-WUAndroidDevice.ja.md) | AndroidデバイスがADBのコマンドを受け付ける準備ができるまで待つ。 |
| [`Wait-WUAndroidDevicePath`](commands/Wait-WUAndroidDevicePath.ja.md) | Androidデバイス上にパスが存在するようになるまで待つ。 |
| [`Watch-WUAndroidLog`](commands/Watch-WUAndroidLog.ja.md) | Androidデバイスのログを追跡する。 |
| [`Watch-WUDockerContainerLog`](commands/Watch-WUDockerContainerLog.ja.md) | Dockerコンテナーのログを追跡する。 |
| [`Write-WUUsbDiskImage`](commands/Write-WUUsbDiskImage.ja.md) | 明確に特定したUSBディスクに、ディスクの生イメージを書き込む。 |

コマンドの完全なヘルプを表示するには、以下を実行します。

```powershell
Get-Help -Name '<CommandName>' -Full
```

名前でコマンドを探すには、以下を実行します。

```powershell
Get-Command -Module 'PSWinUtil' -Name '*Android*'
```
