# テストケース仕様書

[English](test-cases.md) | 日本語

テストケースは、テストの`It`ブロックです。この文書は、`.\dev.ps1 docs`がテストから生成します。

## テストプロシジャー

各テストケースは、単独で実行します。`.\dev.ps1 verify`は、`*.NetworkIntegration.Tests.ps1`のテストケースを除いて実行します。`*.NetworkIntegration.Tests.ps1`のテストケースは、`.\dev.ps1 test-network-integration`で実行します。

## テストケース

### ユニットテスト

#### [AdditionalInstallers.Tests.ps1](../../tests/unit/AdditionalInstallers.Tests.ps1)

| ID | 対象 | 目的 | 入力 |
| --- | --- | --- | --- |
| TC-960dfb1c | Windowsの追加のインストールコマンド | 要求した.NET SDKのパッケージを選ぶ |  |
| TC-98fbd58c | Windowsの追加のインストールコマンド | WhatIfではQMKのインストーラーをダウンロードしない |  |
| TC-2e7ad85e | Windowsの追加のインストールコマンド | 要求したPythonの実行ファイルを使い、要求に応じてPATHの変更を飛ばす |  |
| TC-9f5cfb68 | Windowsの追加のインストールコマンド | 既定で.NET 10 SDKのパッケージを使う |  |

#### [AndroidDeviceCommands.Tests.ps1](../../tests/unit/AndroidDeviceCommands.Tests.ps1)

| ID | 対象 | 目的 | 入力 |
| --- | --- | --- | --- |
| TC-68d49818 | Androidデバイスのコマンド | ADBサーバーを起動、停止及び再起動する |  |
| TC-2e1e49f5 | Androidデバイスのコマンド | デバイスにファイルをコピーし、戻す |  |
| TC-e1226c82 | Androidデバイスのコマンド | 存在しないファイルのpushを拒否する |  |
| TC-a0b1c459 | Androidデバイスのコマンド | ログを消去し、選んだデバイスを再起動する |  |
| TC-9e34eebd | Androidデバイスのコマンド | 準備できたデバイスを、このプロセスの既定として選ぶ |  |
| TC-902d2b0b | Androidデバイスのコマンド | &lt;Case&gt;の既定のデバイスを拒否する | Case=not authorized, Serial=R58M12345<br>Case=not connected, Serial=emulator-5556<br>Case=named with different letter case, Serial=EMULATOR-5554 |
| TC-a2d8d974 | Androidデバイスのコマンド | WhatIfでは何も変えない |  |
| TC-9a9cb1c3 | Androidデバイスのコマンド &gt; Wait-WUAndroidDevice | 最初に準備できたデバイス、又は要求したデバイスを返す |  |
| TC-2b987c1a | Androidデバイスのコマンド &gt; Wait-WUAndroidDevice | デバイスが準備できないときは、タイムアウトの後に諦める |  |
| TC-8bc2cc9c | Androidデバイスのコマンド &gt; Wait-WUAndroidDevice | &lt;TimeoutSeconds&gt;秒のタイムアウトを拒否する | TimeoutSeconds=0<br>TimeoutSeconds=86401 |
| TC-56488271 | Install-WUAndroidSdkPlatform | プラットフォームが&lt;State&gt;で、パッケージのバージョンが&lt;Requested&gt;のときは、&lt;Expected&gt;をインストールする | Expected=platforms/android-36, PackageVersion=$null, Requested=not given, State=missing<br>Expected=platforms/android-36@36.1.0 (forced), PackageVersion=36.1.0, Requested=given, State=missing<br>Expected=$null, PackageVersion=$null, Requested=not given, State=installed<br>Expected=platforms/android-36@36.1.0 (forced), PackageVersion=36.1.0, Requested=given, State=installed |
| TC-43e17f6c | Install-WUAndroidSdkPlatform | WhatIfでは何もインストールしない |  |

#### [AndroidDeviceOperations.Tests.ps1](../../tests/unit/AndroidDeviceOperations.Tests.ps1)

| ID | 対象 | 目的 | 入力 |
| --- | --- | --- | --- |
| TC-3d3adb80 | Androidデバイスの操作 | ハードウェアのプロファイルの動作を変えずに、最初に準備できたデバイスを返す |  |
| TC-34c1bb36 | Androidデバイスの操作 | ログの取得で指定したデバイスを対象にする |  |
| TC-a8ca5d28 | Androidデバイスの操作 | &lt;Selection&gt;の選択で、デバイスのパスを待つ | Parameters=Hashtable, Selection=automatic<br>Parameters=Hashtable, Selection=explicit |
| TC-50494000 | Androidデバイスの操作 | WhatIfではエミュレーターを停止しない |  |

#### [AndroidSdk.Tests.ps1](../../tests/unit/AndroidSdk.Tests.ps1)

| ID | 対象 | 目的 | 入力 |
| --- | --- | --- | --- |
| TC-ccb49a06 | Android SDKの有無 | 構成した場所で、最新の安定版のSDKを使えるようにする |  |
| TC-1e438ee7 | Android SDKの有無 | 全ての安定版のパッケージのバージョン、又は最新のバージョンだけを返す |  |
| TC-14b0a1f8 | Android SDKの有無 | ANDROID_HOMEが未設定のときは、Windows SDKの標準の場所にインストールする |  |
| TC-2a752e7b | Android SDKの有無 | 要求したAPIとBuild Toolsのバージョンを使えるようにする |  |
| TC-cb551f2e | Android SDKの有無 | インストール済みのコンポーネントを再びダウンロードせずに、既存のSDKのデータを残す |  |
| TC-7e3a9170 | Android SDKの有無 | ほかを残して、足りないSDKのコンポーネントを戻す | MissingPath=platform-tools/adb.exe<br>MissingPath=platforms/android-36/android.jar<br>MissingPath=build-tools/36.0.0/aapt2.exe<br>MissingPath=emulator/emulator.exe<br>MissingPath=cmdline-tools/latest/bin/sdkmanager.bat |
| TC-25448d66 | Android SDKの有無 | インストールのプレビューでは、SDKのファイルと環境の設定を変えない |  |
| TC-585580b7 | Android SDKの有無 | インストールの後は、競合する非推奨のSDKのルートなしでANDROID_HOMEを使う |  |
| TC-222f987b | Android SDKの有無 | 実行ファイルの重複を求めずに、別のSDKの使えるツールを使う |  |
| TC-1fafe885 | Android SDKの有無 | 使えるSDKを返す代わりに、使えないエミュレーターを報告する |  |
| TC-8d86c319 | Android SDKの有無 | 無関係なlatestのディレクトリを上書きしない |  |
| TC-83f85236 | Android SDKの有無 | コンポーネントをダウンロードする前に、使えない安定版のSDKを報告する | Catalog=@(platforms/android-37-beta1 1.0.0 preview)<br>Catalog=@(platforms/android-36 2.0.0 stable, build-tools/37.0.0-rc1 37.0.0-rc.1 preview) |

#### [ArchiveAndDirectory.Tests.ps1](../../tests/unit/ArchiveAndDirectory.Tests.ps1)

| ID | 対象 | 目的 | 入力 |
| --- | --- | --- | --- |
| TC-9f169cbe | アーカイブとディレクトリのコマンド | ロックされたアーカイブを、破損が確定したものとして扱わない |  |
| TC-1c599b26 | アーカイブとディレクトリのコマンド | パスに診断の文字列を含むアーカイブを残す |  |
| TC-294b52d9 | アーカイブとディレクトリのコマンド | アーカイブのテストで、明示的なCRCの失敗を認識する |  |
| TC-b1a368d7 | アーカイブとディレクトリのコマンド | コメントの中の引用符を消費せずに、引用符で囲んだ値をインポートする |  |
| TC-3c5678ae | アーカイブとディレクトリのコマンド | アーカイブ、展開先及び選んだ項目をtarに渡す |  |
| TC-04acc020 | アーカイブとディレクトリのコマンド | アーカイブのディレクトリの入力を使うには、Recurseを必須にする |  |
| TC-7dfcdc37 | アーカイブとディレクトリのコマンド | 名前と長さが同じファイルの内容の違いを返す |  |
| TC-73417087 | アーカイブとディレクトリのコマンド | コピー元のディレクトリが区切り文字で終わるときは、アーカイブのフォルダーをミラーする |  |

#### [BoundParameter.Tests.ps1](../../tests/unit/BoundParameter.Tests.ps1)

| ID | 対象 | 目的 | 入力 |
| --- | --- | --- | --- |
| TC-bf306635 | Select-WUBoundParameter | 要求した項目のうち、存在するものだけを返す |  |
| TC-9d9c4bd3 | Select-WUBoundParameter | 既存の項目のnullの値を保つ |  |
| TC-7fa6aadf | Select-WUBoundParameter | 要求した項目がないときは、空のハッシュテーブルを返す |  |

#### [CommandAvailability.Tests.ps1](../../tests/unit/CommandAvailability.Tests.ps1)

| ID | 対象 | 目的 | 入力 |
| --- | --- | --- | --- |
| TC-7320b62f | コマンドの有無を調べるヘルパー | 使えるコマンドだけにtrueを返す |  |
| TC-ffa5a704 | コマンドの有無を調べるヘルパー | コマンド名ごとに結果を1個返す |  |
| TC-0f2f7bcc | コマンドの有無を調べるヘルパー | 使えるコマンドを確認し、ないコマンドを報告する |  |
| TC-777a3d9e | コマンドの有無を調べるヘルパー | 使える複数のコマンドを確認する |  |

#### [CommandLineArgument.Tests.ps1](../../tests/unit/CommandLineArgument.Tests.ps1)

| ID | 対象 | 目的 | 入力 |
| --- | --- | --- | --- |
| TC-1c9de4b0 | ConvertTo-WUCommandLineArgument | 引用符の要らない引数をそのまま保つ |  |
| TC-fd3464d0 | ConvertTo-WUCommandLineArgument | 空の引数を表す |  |
| TC-f61acb7b | ConvertTo-WUCommandLineArgument | 空白と末尾のバックスラッシュを引用符で囲む |  |
| TC-0afad560 | ConvertTo-WUCommandLineArgument | 引数の中の引用符をエスケープする |  |
| TC-6b4284b3 | ConvertTo-WUCommandLineArgument | 要求したときは引数を引用符で囲む |  |
| TC-b0c930fa | ConvertTo-WUCommandLineArgument | NUL文字を拒否する |  |

#### [ConfigurationCommands.Tests.ps1](../../tests/unit/ConfigurationCommands.Tests.ps1)

| ID | 対象 | 目的 | 入力 |
| --- | --- | --- | --- |
| TC-1eb66e02 | Windowsの構成のコマンド | 要求した電源だけを変える |  |
| TC-01b84e42 | Windowsの構成のコマンド | 自動更新を無効にしたときは、ダウンロードの前の通知を使う |  |
| TC-c8835577 | Windowsの構成のコマンド | WhatIfを指定したときは、コンピューターのポリシーを更新しない |  |
| TC-1771f5ac | Windowsの構成のコマンド | サポートする非対話型のJFrogのコマンドで、&lt;Selection&gt;を削除する | Arguments=config remove --quiet, Params=Hashtable, Selection=every profile<br>Arguments=config remove --quiet dev, Params=Hashtable, Selection=one profile |
| TC-80ff704c | Windowsの構成のコマンド | PowerShellの場所からプロジェクトのストアを設定する |  |
| TC-4ee683f3 | Windowsの構成のコマンド | 環境を変える前にSchannelを拒否する |  |
| TC-76e220c3 | Windowsの構成のコマンド | WhatIfを指定したときは、JFrogのプロファイルを削除しない |  |

#### [ConfiguredInstallers.Tests.ps1](../../tests/unit/ConfiguredInstallers.Tests.ps1)

| ID | 対象 | 目的 | 入力 |
| --- | --- | --- | --- |
| TC-b843abfd | Visual Studioのインストーラー | 選んだワークロードと構成を&lt;Edition&gt;のセットアップに渡す | Command=Install-WUVisualStudioCommunity, Edition=Community, PackageId=Microsoft.VisualStudio.2022.Community<br>Command=Install-WUVisualStudioBuildTools, Edition=Build Tools, PackageId=Microsoft.VisualStudio.2022.BuildTools |
| TC-aef0c39b | Visual Studioのインストーラー | .vsconfigファイルでない構成ファイルと、オプションに見えるワークロードを拒否する |  |
| TC-1d830ca3 | Visual Studioのインストーラー | WhatIfでは何もインストールしない |  |
| TC-a080c97b | Install-WUMicrosoftOffice | 指定したOffice展開ツールを構成と共に実行する |  |
| TC-298c9b5f | Install-WUMicrosoftOffice | セットアップのパスを指定しないときは、先にOffice展開ツールをインストールする |  |
| TC-02393f9e | Install-WUMicrosoftOffice | XMLファイルでない構成を拒否する |  |
| TC-fd331bc0 | Install-WUMicrosoftOffice | WhatIfでは何もインストールしない |  |
| TC-8e560a38 | Install-WUOpenSshServer | 機能を追加し、要求に応じてサービスを自動で開始する |  |
| TC-9bb131e4 | Install-WUOpenSshServer | インストール済みの機能を再び追加せず、StartServiceなしではサービスに触れない |  |
| TC-081969eb | Install-WUOpenSshServer | WhatIfでは何も変えない |  |
| TC-f57423e6 | ダウンロードするツールのインストーラー | PATH上のコマンドラッパーと共にPlantUMLをインストールする |  |
| TC-a0493bd2 | ダウンロードするツールのインストーラー | 公開されたチェックサムのアーカイブからだけ、alt-ime-ahkをインストールする |  |
| TC-6c831d2a | ダウンロードするツールのインストーラー | WhatIfでは何もダウンロードしない |  |
| TC-60835b6a | Install-WUGitCredentialManager | &lt;Architecture&gt;に、&lt;Variant&gt;のユーザー用インストーラーをサイレントでインストールする | Architecture=AMD64, Variant=x64<br>Architecture=ARM64, Variant=arm64 |
| TC-c8429442 | Install-WUGitCredentialManager | Git Credential Managerが既に動くときは何もしない |  |
| TC-08d6aca1 | Install-WUGitCredentialManager | パッケージのないアーキテクチャーを拒否する |  |
| TC-8af3d464 | Install-WUGitCredentialManager | WhatIfでは何もインストールしない |  |

#### [ConfirmAction.Tests.ps1](../../tests/unit/ConfirmAction.Tests.ps1)

| ID | 対象 | 目的 | 入力 |
| --- | --- | --- | --- |
| TC-3de067ee | Confirm-WUAction | YesとNoを示し、Noを既定にする |  |
| TC-4e9ea6f4 | Confirm-WUAction | Yesを選んだときは、trueを返す |  |
| TC-c6f99e88 | Confirm-WUAction | Yesが既定のときは、EnterでYesを選ぶ |  |

#### [DeveloperTools.Tests.ps1](../../tests/unit/DeveloperTools.Tests.ps1)

| ID | 対象 | 目的 | 入力 |
| --- | --- | --- | --- |
| TC-9ada036d | Get-WURustVersion | 全てのページから安定版のバージョンを返し、ほかのタグを飛ばす |  |
| TC-09104575 | Get-WURustVersion | Latestでは最新のリリースを返す |  |
| TC-84f7545e | Get-WUSshPrivateKeyFile | 秘密鍵と同じように始まるファイルだけを返す |  |
| TC-0064db26 | Get-WUSshPrivateKeyFile | 秘密鍵を指していても、ファイルのリンクを飛ばす |  |
| TC-95e412f7 | SSHエージェントとCorepackのコマンド | キーを追加する（&lt;Case&gt;） | Case=without a lifetime, Lifetime=$null, Parameters=Hashtable<br>Case=for one second, Lifetime=1, Parameters=Hashtable |
| TC-724f946c | SSHエージェントとCorepackのコマンド | ディレクトリと0の有効期間を拒否する |  |
| TC-1de2b013 | SSHエージェントとCorepackのコマンド | Corepackを有効にする |  |
| TC-3ab971c1 | SSHエージェントとCorepackのコマンド | WhatIfでは何も変えない |  |

#### [DevelopmentVersions.Tests.ps1](../../tests/unit/DevelopmentVersions.Tests.ps1)

| ID | 対象 | 目的 | 入力 |
| --- | --- | --- | --- |
| TC-5e474bcf | 開発ツールのバージョン | WinGetから最初の安定版のバージョンを返す |  |
| TC-acbe2dd5 | 開発ツールのバージョン | RubyInstallerの数字のリビジョンを安定版として受け付ける |  |
| TC-c6fdc179 | 開発ツールのバージョン | 古い&lt;Command&gt;のbinを、現在選んでいるバージョンより前に移す | Command=Set-WUJdkVersion, Executables=@(java.exe, javac.exe)<br>Command=Set-WURubyVersion, Executables=@(ruby.exe)<br>Command=Set-WUFlutterSdkVersion, Executables=@(flutter.bat) |
| TC-61afe345 | 開発ツールのバージョン | Flutterのリリースを、要求したアーキテクチャーとチャネルに絞り込む |  |

#### [DockerCommands.Tests.ps1](../../tests/unit/DockerCommands.Tests.ps1)

| ID | 対象 | 目的 | 入力 |
| --- | --- | --- | --- |
| TC-193a4da8 | Dockerのコマンド | 要求したときだけ、停止したコンテナーを含める |  |
| TC-b1f4edc3 | Dockerのコマンド | 強制を要求せずに、名前を指定したコンテナーを1個削除する |  |
| TC-883c9796 | Dockerのコマンド | 対象の一覧が空のときは何も削除しない |  |
| TC-af29f545 | Dockerのコマンド | WhatIfでは破壊的な呼び出しを飛ばす |  |

#### [DockerContainerCommands.Tests.ps1](../../tests/unit/DockerContainerCommands.Tests.ps1)

| ID | 対象 | 目的 | 入力 |
| --- | --- | --- | --- |
| TC-dfbe565f | Dockerコンテナーのコマンド | 選んだコンテナーを起動し、停止する |  |
| TC-de11123d | Dockerコンテナーのコマンド | Allで実行中の全てのコンテナーを止め、実行中のものがないときは何もしない |  |
| TC-036f430f | Dockerコンテナーのコマンド | コンテナーにファイルをコピーし、戻す |  |
| TC-7bb1e760 | Dockerコンテナーのコマンド | dockerがオプションとして読むコンテナー名と、存在しないローカルのファイルを拒否する |  |
| TC-0dc3ad8c | Dockerコンテナーのコマンド | 対話型のシェルを開き、ログを末尾から追う |  |
| TC-04eff5e6 | Dockerコンテナーのコマンド | WhatIfでは何も変えない |  |

#### [GalleryInstallers.Tests.ps1](../../tests/unit/GalleryInstallers.Tests.ps1)

| ID | 対象 | 目的 | 入力 |
| --- | --- | --- | --- |
| TC-bd727f09 | Galleryのインストーラー | &lt;Installer&gt;で想定するパッケージを使う | Installer=Install-WU7ZipPowerShellModule, PackageId=7Zip4Powershell<br>Installer=Install-WUPSScriptAnalyzer, PackageId=PSScriptAnalyzer<br>Installer=Install-WUPSWindowsUpdate, PackageId=PSWindowsUpdate |

#### [GoogleJapaneseInputSettings.Tests.ps1](../../tests/unit/GoogleJapaneseInputSettings.Tests.ps1)

| ID | 対象 | 目的 | 入力 |
| --- | --- | --- | --- |
| TC-b4bc86cc | Google日本語入力の構成 | ほかのフィールドを残し、選んだスペースの幅を置き換える |  |
| TC-cfc3dc30 | Google日本語入力の構成 | 切り詰められた設定ファイルを拒否する |  |
| TC-a320ce70 | Google日本語入力の設定ファイルの書き込み | 両方の設定を更新し、ほかのフィールドを残し、変更をバックアップする |  |
| TC-853f02cb | Google日本語入力の設定ファイルの書き込み | 既定でMS-IMEのキー配列を選ぶ |  |
| TC-88d60833 | Google日本語入力の設定ファイルの書き込み | &lt;Command&gt;をWhatIfで実行したときは、1バイトも変えず、バックアップも作らない | Command=Set-WUGoogleJapaneseInputHalfWidthSpace<br>Command=Set-WUGoogleJapaneseInputKeymap |
| TC-5b4daa18 | Google日本語入力の設定ファイルの書き込み | バックアップを作らずに、切り詰められたファイルを残す |  |

#### [InstallAndroidCli.Tests.ps1](../../tests/unit/InstallAndroidCli.Tests.ps1)

| ID | 対象 | 目的 | 入力 |
| --- | --- | --- | --- |
| TC-e4d4f1bc | Install-WUAndroidCli | CLIがないときは、インストールして確認する |  |
| TC-f9b79ae4 | Install-WUAndroidCli | 環境を更新した後もCLIが使えないときは報告する |  |
| TC-e85cb9b7 | Install-WUAndroidCli | 使えるCLIはそのままにする |  |
| TC-d223e71a | Install-WUAndroidCli | WhatIfを指定したときはインストールしない |  |

#### [InstallAndroidComponent.Tests.ps1](../../tests/unit/InstallAndroidComponent.Tests.ps1)

| ID | 対象 | 目的 | 入力 |
| --- | --- | --- | --- |
| TC-9a3bd64b | Androidのコンポーネントのインストール | 要求したバージョンのエミュレーターをインストールする |  |
| TC-e7a89760 | Androidのコンポーネントのインストール | WhatIfではエミュレーターをインストールしない |  |

#### [InstallAndroidStudio.Tests.ps1](../../tests/unit/InstallAndroidStudio.Tests.ps1)

| ID | 対象 | 目的 | 入力 |
| --- | --- | --- | --- |
| TC-aa50724f | Install-WUAndroidStudio | WinGetで正確なAndroid Studioのパッケージを要求する |  |
| TC-8148d9f8 | Install-WUAndroidStudio | インストールのプレビューではWinGetを実行しない |  |
| TC-977f4d35 | Install-WUAndroidStudio | 失敗したインストールを報告する |  |

#### [InstallChatGpt.Tests.ps1](../../tests/unit/InstallChatGpt.Tests.ps1)

| ID | 対象 | 目的 | 入力 |
| --- | --- | --- | --- |
| TC-5e6ef06f | Install-WUChatGpt | ChatGPTをMicrosoft Storeのソースに任せる |  |
| TC-e51806eb | Install-WUChatGpt | ChatGPTのインストールのプレビューでは、ネイティブのパッケージマネージャーを呼ばない |  |

#### [InstallChrome.Tests.ps1](../../tests/unit/InstallChrome.Tests.ps1)

| ID | 対象 | 目的 | 入力 |
| --- | --- | --- | --- |
| TC-5f722c0a | Install-WUChrome | Google Chromeをインストールし、パッケージマネージャーの出力を返す |  |
| TC-4818bfee | Install-WUChrome | インストールのプレビューでは、どのパッケージもインストールしない |  |
| TC-f8781567 | Install-WUChrome | 失敗したインストールを報告する |  |

#### [InstallClaudeCode.Tests.ps1](../../tests/unit/InstallClaudeCode.Tests.ps1)

| ID | 対象 | 目的 | 入力 |
| --- | --- | --- | --- |
| TC-29d286af | Install-WUClaudeCode | Claude Codeをインストールし、パッケージマネージャーの出力を返す |  |
| TC-6919a3f8 | Install-WUClaudeCode | インストールのプレビューでは、どのパッケージもインストールしない |  |
| TC-e0382d33 | Install-WUClaudeCode | 失敗したインストールを報告する |  |

#### [InstallFlowLauncher.Tests.ps1](../../tests/unit/InstallFlowLauncher.Tests.ps1)

| ID | 対象 | 目的 | 入力 |
| --- | --- | --- | --- |
| TC-98877803 | Install-WUFlowLauncher | 正確なパッケージIDに任せる |  |
| TC-4df29541 | Install-WUFlowLauncher | WhatIfとConfirmをインストーラーに渡す |  |

#### [InstallGit.Tests.ps1](../../tests/unit/InstallGit.Tests.ps1)

| ID | 対象 | 目的 | 入力 |
| --- | --- | --- | --- |
| TC-ca99f6a9 | Install-WUGit | コマンドが既に使えるときはGitをインストールしない |  |
| TC-84efdc26 | Install-WUGit | コマンドがないときは、Gitをインストールし、現在のプロセスを更新する |  |
| TC-070dec7a | Install-WUGit | WhatIfの間は、インストールもプロセスの更新もしない |  |
| TC-eaeaeea8 | Install-WUGit | インストールの後もGitが使えないときは報告する |  |

#### [InstallGitHubCli.Tests.ps1](../../tests/unit/InstallGitHubCli.Tests.ps1)

| ID | 対象 | 目的 | 入力 |
| --- | --- | --- | --- |
| TC-0fdf7ef4 | Install-WUGitHubCli | GitHub CLIをインストールし、パッケージマネージャーの出力を返す |  |
| TC-39008f53 | Install-WUGitHubCli | インストールのプレビューでは、どのパッケージもインストールしない |  |
| TC-a4046d6f | Install-WUGitHubCli | 失敗したインストールを報告する |  |

#### [InstallNeeView.Tests.ps1](../../tests/unit/InstallNeeView.Tests.ps1)

| ID | 対象 | 目的 | 入力 |
| --- | --- | --- | --- |
| TC-c77c47f4 | Install-WUNeeView | 正確なパッケージIDに任せる |  |
| TC-6364703d | Install-WUNeeView | WhatIfとConfirmをインストーラーに渡す |  |

#### [InstallNotoSansJp.Tests.ps1](../../tests/unit/InstallNotoSansJp.Tests.ps1)

| ID | 対象 | 目的 | 入力 |
| --- | --- | --- | --- |
| TC-63562145 | Install-WUNotoSansJp | 固定したバージョンのフォントを、以前のバージョンのレジストリの名前でインストールする |  |
| TC-f3525783 | Install-WUNotoSansJp | WhatIfではインストールを飛ばす |  |

#### [InstallWaifu2xExtensionGui.Tests.ps1](../../tests/unit/InstallWaifu2xExtensionGui.Tests.ps1)

| ID | 対象 | 目的 | 入力 |
| --- | --- | --- | --- |
| TC-4e8213fa | Install-WUWaifu2xExtensionGui | 完全なパッケージをインストールし、同じリリースを再利用する |  |
| TC-0fa7e760 | Install-WUWaifu2xExtensionGui | インストールを公開せずに、破損したダウンロードを削除する |  |
| TC-975999cc | Install-WUWaifu2xExtensionGui | インストールのプレビューではGitHubに接続しない |  |

#### [InstallWingetPackage.Tests.ps1](../../tests/unit/InstallWingetPackage.Tests.ps1)

| ID | 対象 | 目的 | 入力 |
| --- | --- | --- | --- |
| TC-644eca08 | Install-WUWingetPackage | 正確なパッケージをインストールし、両方の契約に同意する |  |
| TC-cd0708f3 | Install-WUWingetPackage | ラッパーのパッケージのoverrideとバージョンをWinGetに渡す |  |
| TC-737cb479 | Install-WUWingetPackage | インストールのプレビューではパッケージをインストールしない |  |
| TC-8f3e0348 | Install-WUWingetPackage | wingetが失敗したときは終了コードを報告する |  |

#### [Installer.Tests.ps1](../../tests/unit/Installer.Tests.ps1)

| ID | 対象 | 目的 | 入力 |
| --- | --- | --- | --- |
| TC-01dd4d17 | PSWinUtilのインストーラー | 現在のユーザーに、最新の安定版のリリースパッケージをインストールする |  |
| TC-75c7a5dd | PSWinUtilのインストーラー | プレビュー版を要求したときは、最新のプレビュー版をインストールする |  |
| TC-a51d0dca | PSWinUtilのインストーラー | 安定版のリリースパッケージがないときはプレビュー版を求める |  |
| TC-5c63cb3c | PSWinUtilのインストーラー | 再び実行したときは、同じバージョンのインストール済みのコピーを置き換える |  |
| TC-f06f81e0 | PSWinUtilのインストーラー | ダウンロードしたパッケージがダイジェストと一致しないときは、インストール済みのコピーを残す |  |
| TC-d31a5a42 | PSWinUtilのインストーラー | モジュールのバージョンがリリースと異なるパッケージを拒否する |  |
| TC-b335c2d5 | PSWinUtilのインストーラー | 何かをインストールする前に、無効なバージョンを拒否する |  |
| TC-9ef03be1 | PSWinUtilのインストーラー | 置き換えに失敗した後で戻せないときは、以前のインストールを残す |  |
| TC-bb027f9f | PSWinUtilのインストーラーの実行ポリシーの警告 | &lt;Name&gt;に&lt;Expected&gt;を警告する | 11件のデータ |

#### [JapaneseFontInstallers.Tests.ps1](../../tests/unit/JapaneseFontInstallers.Tests.ps1)

| ID | 対象 | 目的 | 入力 |
| --- | --- | --- | --- |
| TC-7ff57e50 | 日本語フォントのインストーラー | 日本語のNoto Sans Monoの両方の太さを選ぶ |  |
| TC-524e691c | 日本語フォントのインストーラー | Source Han Monoのコレクションを直接使う |  |
| TC-b6ad0dc8 | 日本語フォントのインストーラー | Noto Serif JPをファミリー名で登録する |  |
| TC-48d80262 | 日本語フォントのインストーラー | &lt;Command&gt;をWhatIfで実行したときは、フォントをインストールしない | Command=Install-WUNotoSansJp<br>Command=Install-WUNotoSansMonoCjkJp<br>Command=Install-WUNotoSerifJp<br>Command=Install-WUSourceHanMono<br>Command=Install-WUMonaspace<br>Command=Install-WUCica<br>Command=Install-WUUdevGothic |
| TC-b5d04574 | 日本語フォントのインストーラー | Monaspaceの5個の可変フォントを選ぶ |  |
| TC-f21a8b33 | Install-WUUserFontPackage | フォントをセッションに読み込み、そのパスを登録し、アプリに通知する |  |
| TC-039e8638 | Install-WUUserFontPackage | レジストリの項目に、指定した表示名を使う |  |
| TC-ab0fc878 | Install-WUUserFontPackage | ファイルを置き換える前に、読み込んだフォントを解放する |  |

#### [JavaExtraCaCertificate.Tests.ps1](../../tests/unit/JavaExtraCaCertificate.Tests.ps1)

| ID | 対象 | 目的 | 入力 |
| --- | --- | --- | --- |
| TC-a2d6e493 | Set-WUJavaExtraCaCertificate | 要求したスコープで、JAVA_HOMEにインポートし、JAVA_TOOL_OPTIONSを構成する |  |
| TC-0ecfd3dd | Set-WUJavaExtraCaCertificate | プレビューでは、keytoolを呼ばず、環境も更新しない |  |

#### [KeyboardRemapping.Tests.ps1](../../tests/unit/KeyboardRemapping.Tests.ps1)

| ID | 対象 | 目的 | 入力 |
| --- | --- | --- | --- |
| TC-db2f9f7c | レジストリのフェイクを使うキーマッピングの公開の動作 | マッピングをWindowsのScancode Mapの形式でエンコードし、その状態を返す |  |
| TC-5e29439c | レジストリのフェイクを使うキーマッピングの公開の動作 | 重複なしでソースを更新し、選んだマッピングだけを削除する |  |
| TC-61c907a2 | レジストリのフェイクを使うキーマッピングの公開の動作 | プレビューの間は、保存したマッピングを残す |  |
| TC-0d9ea0a7 | レジストリのフェイクを使うキーマッピングの公開の動作 | 不正な形式の保存したデータを拒否し、解析せずに削除できる | テストの実行時に決まる |
| TC-023290c5 | レジストリのフェイクを使うキーマッピングの公開の動作 | 誤ったレジストリの型で保存した値を拒否する |  |

#### [NativeCommandResult.Tests.ps1](../../tests/unit/NativeCommandResult.Tests.ps1)

| ID | 対象 | 目的 | 入力 |
| --- | --- | --- | --- |
| TC-5d456982 | NativeCommandResult.ToDebugString | 終了コード、stderr、stdoutの順にJSONで返す |  |
| TC-97046190 | NativeCommandResult.ToDebugString | 出力を取り込まなかったときは、空のメッセージを返す |  |
| TC-b595d942 | NativeCommandResult.ToDebugString | CRLFの前に改行を足さずに、stderrとstdoutを結合する |  |

#### [NativeEncodingAndAndroid.Tests.ps1](../../tests/unit/NativeEncodingAndAndroid.Tests.ps1)

| ID | 対象 | 目的 | 入力 |
| --- | --- | --- | --- |
| TC-3e0c16ce | Set-WUNativeCommandEncoding | ネイティブコマンドの全てのエンコードをUTF-8に設定する |  |
| TC-baea1d65 | Set-WUNativeCommandEncoding | WhatIfではエンコードを変えない |  |
| TC-f7ceb665 | Set-WUProgressPreference | セッションの進行状況の設定を設定する |  |
| TC-6b6da619 | Set-WUProgressPreference | WhatIfでは進行状況の設定を変えない |  |
| TC-88b72aeb | Set-WUProgressPreference | ActionPreferenceでない値を拒否する |  |
| TC-5525120d | ConvertTo-WUNativeCommandArgument | Windows PowerShellで空の引数を保つ |  |
| TC-cd9070c2 | ConvertTo-WUNativeCommandArgument | 空でない引数をそのまま返す |  |
| TC-6ead1be1 | ConvertTo-WUPSStringLiteral | 既定で単一引用符を使う |  |
| TC-16354721 | ConvertTo-WUPSStringLiteral | 埋め込まれた単一引用符を二重にする |  |
| TC-8e41a000 | ConvertTo-WUPSStringLiteral | 空の単一引用符の文字列を表す |  |
| TC-49e927c8 | ConvertTo-WUPSStringLiteral | 二重引用符の文字列を、値を変えずにエスケープする |  |
| TC-974d28c5 | ConvertTo-WUPSStringLiteral | 空の二重引用符の文字列を表す |  |
| TC-d36210c8 | ConvertTo-WUPSStringLiteral | 入力の配列を順に変換する |  |
| TC-e405ae73 | ConvertTo-WUPSStringLiteral | パイプラインから文字列を受け付ける |  |
| TC-a7a3ccd8 | Androidの仮想デバイス | プロセスを起動せずに、ローカルの全てのAndroid仮想デバイスを一覧にする |  |
| TC-23a6ea27 | Androidの仮想デバイス | 仮想デバイスを登録していないときは、名前を返さない |  |
| TC-e9ed9d15 | Androidの仮想デバイス | 名前の前後の空白を除き、空行を無視する |  |
| TC-abc33238 | Androidの仮想デバイス | デバイスを一覧にするときは、PATH上のemulator.exeを必須にする |  |
| TC-6c25085c | Androidの仮想デバイス | デバイス名を返さずに、一覧のコマンドの失敗を報告する |  |
| TC-602468f1 | Androidの仮想デバイス | PATH上のemulator.exeを必須にする |  |
| TC-9b73ae9a | Androidの仮想デバイス | 一覧のコマンドの失敗を報告する |  |
| TC-576095c3 | Androidの仮想デバイス | Android仮想デバイスを1個以上必須にする |  |
| TC-4f079567 | Androidの仮想デバイス | 既定で全てのAndroid仮想デバイスを起動する |  |
| TC-be172a18 | Androidの仮想デバイス | 選んだAndroid仮想デバイスを起動する |  |
| TC-99255352 | Androidの仮想デバイス | 不明なAndroid仮想デバイスの名前を拒否する |  |
| TC-a2afb1b0 | Androidの仮想デバイス | ポートの空きを確認する前に、明示したPortと共に不明なNameを拒否する |  |
| TC-35110030 | Androidの仮想デバイス | 空白と括弧を含む有効なAVDの名前を引用符で囲む |  |
| TC-5ef77b61 | Androidの仮想デバイス | WhatIfではプロセスを起動しない |  |
| TC-953986a0 | Androidの仮想デバイス | adbがエミュレーターを報告しないときは、最初のエミュレーターのポートを整数で返す |  |
| TC-3207f729 | Androidの仮想デバイス | エミュレーター以外のデバイスを無視し、デバイスの状態にかかわらず使用中のポートを飛ばす |  |
| TC-c724cf80 | Androidの仮想デバイス | 使用中の最大のポートの次ではなく、最初の空きを使う |  |
| TC-b1c49650 | Androidの仮想デバイス | サポートする偶数のコンソールポートの範囲外のadbのシリアルを無視する |  |
| TC-4fee6286 | Androidの仮想デバイス | &lt;Address&gt;のポート&lt;UnavailablePort&gt;をバインドできないときは、そのコンソールポートを除く | テストの実行時に決まる |
| TC-dcdfeddb | Androidの仮想デバイス | 隣のadbのポートをバインドできないときは、最大のコンソールポートを割り当てない |  |
| TC-cb83e396 | Androidの仮想デバイス | サポートする最後のコンソールポートを選べる |  |
| TC-df3ca054 | Androidの仮想デバイス | プロセスを起動せずに、使い切ったことを報告する |  |
| TC-a70c891b | Androidの仮想デバイス | NoWaitでも、ポートの選択と起動にadb.exeを必須にする |  |
| TC-be11adfe | Androidの仮想デバイス | ポートを割り当てず、プロセスも起動せずに、adb devicesの失敗を報告する |  |
| TC-fb7ec3ce | Androidの仮想デバイス | 明示したポートで起動し、その正確なシリアルを待つ |  |
| TC-3d66e290 | Androidの仮想デバイス | 無効なコンソールポート&lt;Port&gt;を拒否する | Port=5553<br>Port=5555<br>Port=5683<br>Port=0 |
| TC-bfa8b042 | Androidの仮想デバイス | ローカルのAVDが1個だけでも、PortにはNameを必須にする |  |
| TC-29df1aa2 | Androidの仮想デバイス | Portを指定したときは、Nameをちょうど1個必須にする |  |
| TC-bf45fc13 | Androidの仮想デバイス | 仮想デバイスの任意の一部を、要求した順に起動する |  |
| TC-ca0f154d | Androidの仮想デバイス | ポートの空きを確認する前に、重複したNameを拒否する |  |
| TC-d697bd88 | Androidの仮想デバイス | &lt;State&gt;と報告済みの、指定したポートを拒否する | State=device<br>State=offline<br>State=unauthorized |
| TC-2c4366b8 | Androidの仮想デバイス | adbが報告したポートを自動で飛ばす |  |
| TC-1a77a786 | Androidの仮想デバイス | adbが登録する前に、NoWaitで全てのAVDに異なるポートを割り当てる |  |
| TC-bbfff84e | Androidの仮想デバイス | NoWaitでは、名前を指定したデバイスを待たない |  |
| TC-c6ea3e58 | Androidの仮想デバイス | Windows PowerShellのErrorAction Stopでも、ネイティブのadb devicesのstderrを扱う |  |
| TC-7b620513 | Androidの仮想デバイス | adbの待機に失敗したときも、起動した全てのエミュレーターを動かしたままにする |  |
| TC-34b34483 | Androidの仮想デバイス | 後の起動に失敗したときも、先に起動したエミュレーターを動かしたままにする |  |
| TC-1dce0d61 | Androidの仮想デバイス | ポートを3個選ぶときに、ポートの空きを1回だけ集める |  |
| TC-321740ab | Androidの仮想デバイス | adbとTCPのポートの組を対応付け、重複を除く |  |
| TC-c4c8f9cf | Androidの仮想デバイス | ポートの配列に、順に並んだ真偽値の結果を返す |  |
| TC-d7011e9e | Androidの仮想デバイス | 全てのパイプライン入力に、空きの観測を1回だけ使う |  |
| TC-52069c8c | Androidの仮想デバイス | 直接入力した配列の中の無効なポートを拒否する | InvalidPort=5553<br>InvalidPort=5555<br>InvalidPort=5683 |
| TC-c24cb061 | Androidの仮想デバイス | 無効なパイプラインのポートを拒否する |  |
| TC-1e20a4cb | Androidの仮想デバイス | 1個又は複数の異なるポートを昇順で選ぶ |  |
| TC-5c1a84d2 | Androidの仮想デバイス | ポートを探す前に、無効な要求数を拒否する | Count=0<br>Count=65 |
| TC-3b15665a | Androidの仮想デバイス | 残りのポートが足りないときは、一部のポートを返さず、デバイスも起動しない |  |
| TC-7747308a | Androidの仮想デバイス | グループ全体を待機処理に渡す前に、3個のデバイスを1回ずつ起動する |  |
| TC-9a1601ef | Androidの仮想デバイス | NoWait又はWhatIfでは、待機処理を呼ばない |  |
| TC-06c6ccfd | Androidの仮想デバイス | 現在のAVDの名前を、大文字と小文字を区別しない前方一致で補完する |  |
| TC-b2d6d2cb | Androidの仮想デバイス | 空のNameを補完するときは、全てのAVDの名前を返す |  |
| TC-5d576e24 | Androidの仮想デバイス | エミュレーターの一覧の取得の失敗を、引数の補完から漏らさない |  |
| TC-f4e38502 | Wait-WUAndroidEmulator | 監視の前に全てのadbの待機処理を開始し、起動の完了を照会しない |  |
| TC-dfaf3522 | Wait-WUAndroidEmulator | エミュレーター及びadbの待機処理を止めずに、終了したエミュレーターのプロセスを報告する |  |
| TC-a5ad7228 | Wait-WUAndroidEmulator | グループがタイムアウトしたときは、終わっていないadbの待機処理だけを止めて待つ |  |

#### [NetworkAndIme.Tests.ps1](../../tests/unit/NetworkAndIme.Tests.ps1)

| ID | 対象 | 目的 | 入力 |
| --- | --- | --- | --- |
| TC-30e51e89 | Windowsのネットワークのコマンド | 使えるTCPのポートを返す |  |
| TC-c2532e55 | Windowsのネットワークのコマンド | 選んだ公開IPのサービスを使う |  |
| TC-087479a2 | Windowsのネットワークのコマンド | WhatIfではnetshを起動しない |  |
| TC-01a164a5 | Google日本語入力の登録 | 正規化した既存の日本語の項目を1回だけ更新する |  |

#### [NetworkSettings.Tests.ps1](../../tests/unit/NetworkSettings.Tests.ps1)

| ID | 対象 | 目的 | 入力 |
| --- | --- | --- | --- |
| TC-9d706714 | Set-WUStaticIPAddress | プレフィックス長&lt;PrefixLength&gt;のIPv4アドレスを割り当てる | PrefixLength=1<br>PrefixLength=24<br>PrefixLength=32 |
| TC-adfce361 | Set-WUStaticIPAddress | プレフィックス長&lt;PrefixLength&gt;を拒否する | PrefixLength=0<br>PrefixLength=33 |
| TC-27e8823d | Set-WUStaticIPAddress | IPv6の&lt;Parameter&gt;を拒否する | Address=fd00::20, Gateway=$null, Parameter=address<br>Address=192.168.10.20, Gateway=fd00::1, Parameter=gateway |
| TC-f3454125 | Set-WUStaticIPAddress | WhatIfではアドレスを割り当てない |  |
| TC-0bda3936 | Set-WUGoogleDns | &lt;AddressFamily&gt;のサーバーをGoogle Public DNSで置き換え、以前のサーバーを報告する | AddressFamily=IPv4, Expected=@(8.8.8.8, 8.8.4.4), Previous=192.168.10.1<br>AddressFamily=IPv6, Expected=@(2001:4860:4860::8888, 2001:4860:4860::8844), Previous=fd00::1 |
| TC-54c6fed8 | Set-WUGoogleDns | WhatIfではサーバーを残す |  |
| TC-63b0b59b | Set-WUHostName | コンピューター名を変える |  |
| TC-ded3b84e | Set-WUHostName | WhatIfでは名前を変えない |  |

#### [NewAndroidEmulator.Tests.ps1](../../tests/unit/NewAndroidEmulator.Tests.ps1)

| ID | 対象 | 目的 | 入力 |
| --- | --- | --- | --- |
| TC-8aa46c5c | Android AVDの選択とエラー | 最新の標準のPixelと、一致する安定版のAPIを数値で選ぶ |  |
| TC-4f4eae9d | Android AVDの選択とエラー | イメージのパッケージのバージョンをAPIと別に固定し、ダウングレードを許す |  |
| TC-a93fb6b5 | Android AVDの選択とエラー | 観測したWindows CLIの終了コードの後も続行する |  |
| TC-a67f14e4 | Android AVDの選択とエラー | SDKのインストールのほかの終了コードを拒否する | ExitCode=1<br>ExitCode=23 |
| TC-4f52c996 | Android AVDの選択とエラー | インストールの前に、別のAPIだけにあるパッケージのバージョンを拒否する |  |
| TC-f8d463d7 | Android AVDの選択とエラー | 作成用のプロファイルIDを、既存のAVDの名前と分けて一覧にする |  |
| TC-378c7825 | Android AVDの選択とエラー | 安定版のシステムイメージを、そのパッケージの座標と共に一覧にする |  |
| TC-3ab47d91 | Android AVDの選択とエラー | 空のカタログにはプロファイルIDを返さない |  |
| TC-e434f085 | Android AVDの選択とエラー | 作成用のプロファイルを一覧にするには、PATH上のavdmanagerを必須にする |  |
| TC-945a9e76 | Android AVDの選択とエラー | 明示したデバイス、API、タグ、ABI及び名前に従う |  |
| TC-3f97797a | Android AVDの選択とエラー | 選んだイメージの種類で使えないAPIを拒否する |  |
| TC-78f28c26 | Android AVDの選択とエラー | 不明なデバイスを拒否する |  |
| TC-70f330ba | Android AVDの選択とエラー | プロファイルを作り出さずに、空のデバイスのカタログを報告する |  |
| TC-cacd135f | Android AVDの選択とエラー | 安定版のシステムイメージの空のカタログを報告する |  |
| TC-3021d874 | Android AVDの選択とエラー | 既定で既存のAVDを残す |  |
| TC-735bd940 | Android AVDの選択とエラー | Forceを指定したときだけ、既存のデバイスの構成を置き換える |  |
| TC-0f674a80 | Android AVDの選択とエラー | 作成の後もAndroid SDKの環境変数を保つ |  |
| TC-4185167c | Android AVDの選択とエラー | WhatIfで変更をプレビューする前に、使える状態を読む |  |

#### [PSScript.Tests.ps1](../../tests/unit/PSScript.Tests.ps1)

| ID | 対象 | 目的 | 入力 |
| --- | --- | --- | --- |
| TC-4218b000 | Test-WUPSScript | 有効なスクリプトの文字列にはtrueを返す |  |
| TC-31a91553 | Test-WUPSScript | 無効なスクリプトの文字列にはfalseを返す |  |
| TC-87299ff7 | Test-WUPSScript | 要求したときは、パーサーの詳細を返す |  |
| TC-25932f39 | Assert-WUPSScript | 有効な構文には何も出力しない |  |
| TC-1a8aef39 | Assert-WUPSScript | 無効な構文ではパーサーのエラーを報告する |  |

#### [PathEnvironment.Tests.ps1](../../tests/unit/PathEnvironment.Tests.ps1)

| ID | 対象 | 目的 | 入力 |
| --- | --- | --- | --- |
| TC-f547f2f0 | Compare-WUPath | 入力を変えずに、Windowsのパスの綴りを正規化する |  |
| TC-4545230c | Compare-WUPath | &lt;Scope&gt;のスコープでは、プロセスだけの変数を使わない | Scope=User<br>Scope=Machine |
| TC-5cea310d | Compare-WUPath | ユーザーのスコープには、現在のユーザーの環境ブロックを使う |  |
| TC-fde997ac | Compare-WUPath | 展開したパスが最初のバッファーを超えるときも、ユーザーの環境変数の参照を展開する |  |
| TC-be0a09c6 | Compare-WUPath | 未解決の変数を、現在のディレクトリからの相対パスにしない |  |
| TC-aecfce9f | Compare-WUPath | 比較の間に、相対パスを絶対パスにしない |  |
| TC-878fcc23 | Compare-WUPath | 完全修飾パスの未解決の変数をまとめない |  |
| TC-d5fb7567 | Compare-WUPath | 完全修飾のルートを、不完全な綴りと区別する |  |

#### [QueryAndSdkComponentCommands.Tests.ps1](../../tests/unit/QueryAndSdkComponentCommands.Tests.ps1)

| ID | 対象 | 目的 | 入力 |
| --- | --- | --- | --- |
| TC-b6359b95 | コンピューターとアカウントの照会 | コンピューター名を返す |  |
| TC-e77bc6b1 | コンピューターとアカウントの照会 | USBディスクだけを返す |  |
| TC-5d8d1d15 | コンピューターとアカウントの照会 | 保存したMicrosoftアカウントの名前を返し、キーがないときは何も返さない |  |
| TC-e0ffce47 | コンピューターとアカウントの照会 | JFrog CLIの構成の文字列を返す |  |
| TC-c31b32e1 | コンピューターとアカウントの照会 | &lt;Tool&gt;のバージョンをWinGetのパッケージから返し、Latestでは最新のものを返す | Command=Get-WUGoVersion, PackageId=GoLang.Go, Tool=Go<br>Command=Get-WUNodeJsVersion, PackageId=OpenJS.NodeJS.LTS, Tool=Node.js |
| TC-4f918f36 | Android SDKのディレクトリとコンポーネント | &lt;Source&gt;をSDKのディレクトリとして使う | Expected=C:\\Sdk\\Home, Root=C:\\Sdk\\Root, SdkHome=C:\\Sdk\\Home, Source=ANDROID_HOME<br>Expected=C:\\Sdk\\Root, Root=C:\\Sdk\\Root, SdkHome=$null, Source=ANDROID_SDK_ROOT<br>Expected=C:\\Users\\Example\\AppData\\Local\\Android\\Sdk, Root=$null, SdkHome=$null, Source=the standard location |
| TC-65d91e0c | Android SDKのディレクトリとコンポーネント | &lt;Marker&gt;がないときだけ&lt;Package&gt;をインストールする | Command=Install-WUAndroidBuildTool, Marker=build-tools\\36.0.0\\aapt2.exe, Package=build-tools/36.0.0, Parameters=Hashtable<br>Command=Install-WUAndroidCommandLineTool, Marker=cmdline-tools\\latest\\bin\\sdkmanager.bat, Package=cmdline-tools/latest, Parameters=Hashtable<br>Command=Install-WUAndroidCommandLineTool, Marker=cmdline-tools\\19.0\\bin\\sdkmanager.bat, Package=cmdline-tools/19.0, Parameters=Hashtable<br>Command=Install-WUAndroidPlatformTool, Marker=platform-tools\\adb.exe, Package=platform-tools, Parameters=Hashtable |
| TC-67be1e46 | Android SDKのディレクトリとコンポーネント | adbがあっても、要求したPlatform Toolsのバージョンを再インストールする |  |
| TC-e62a0e69 | Android SDKのディレクトリとコンポーネント | &lt;Expected&gt;でないバージョンを拒否する | Command=Install-WUAndroidBuildTool, Expected=major.minor.patch, Version=36<br>Command=Install-WUAndroidCommandLineTool, Expected=latest or major.minor, Version=19.0.1<br>Command=Install-WUAndroidPlatformTool, Expected=major.minor.patch, Version=latest |
| TC-420c674d | AndroidのログとGit Credential Managerのコマンド | 選んだデバイスのログを流す |  |
| TC-9e883a82 | AndroidのログとGit Credential Managerのコマンド | Git Credential Managerを構成し、WhatIfでは何もしない |  |

#### [RegistrySetting.Tests.ps1](../../tests/unit/RegistrySetting.Tests.ps1)

| ID | 対象 | 目的 | 入力 |
| --- | --- | --- | --- |
| TC-ad9b69cc | Get-WURegistrySetting | Autoでは、コンピューターより先にユーザーを対象に使う |  |
| TC-343aa585 | Get-WURegistrySetting | Machineを選んだときは、コンピューターを対象に使う |  |
| TC-5298293d | Get-WURegistrySetting | 複数のスコープから、それぞれの状態を取得する |  |
| TC-721384fc | Get-WURegistrySetting | 明示したスコープと組み合わせたAutoを拒否する |  |
| TC-e743c731 | Get-WURegistrySetting | NotConfiguredより先にRemoveの選択肢を返す |  |
| TC-3104372a | Get-WURegistrySetting | 全てのプロパティがなく、どの選択肢とも一致しないときは、NotConfiguredを返す |  |
| TC-fe449233 | Get-WURegistrySetting | プロパティの値が一つの選択肢と一致しないときは、Mixedを返す |  |

#### [SpecializedInstallers.Tests.ps1](../../tests/unit/SpecializedInstallers.Tests.ps1)

| ID | 対象 | 目的 | 入力 |
| --- | --- | --- | --- |
| TC-3670d007 | Windowsの特殊なインストーラー | 現在のLINE DesktopのStoreの製品を選ぶ |  |
| TC-015ed0f3 | Windowsの特殊なインストーラー | WhatIfではNVIDIAのダウンロードを飛ばす |  |

#### [SplitNewLine.Tests.ps1](../../tests/unit/SplitNewLine.Tests.ps1)

| ID | 対象 | 目的 | 入力 |
| --- | --- | --- | --- |
| TC-fbce6bef | Split-WUNewLine | パイプラインからのWindowsとUnixの両方のコマンドの出力を分割する |  |
| TC-4204d245 | Split-WUNewLine | 空行と最後の空の行を保つ |  |

#### [SshAndAdmin.Tests.ps1](../../tests/unit/SshAndAdmin.Tests.ps1)

| ID | 対象 | 目的 | 入力 |
| --- | --- | --- | --- |
| TC-42bb033a | New-WUSshKey | WhatIfではキーを作らない |  |
| TC-06d03854 | New-WUSshKey | キーファイルがあるときは、Forceを必須にする |  |
| TC-64ba4ec6 | New-WUSshKey | ssh-keygenが使えないときは、既存のキーを残す |  |
| TC-ab62224a | New-WUSshKey | 選んだ引数をssh-keygenに渡す |  |
| TC-742771fa | New-WUSshKey | 空のコメントとパスフレーズの引数を保つ |  |
| TC-03e89a8c | New-WUSshKey | ssh-keygenの失敗を報告する |  |
| TC-ff098388 | Edit-WUSshKey | WhatIfではキーを編集しない |  |
| TC-d75b8b9a | Edit-WUSshKey | コメントの編集の引数を使う |  |
| TC-5e7085a3 | Edit-WUSshKey | 空のパスフレーズの引数を保つ |  |
| TC-d39044c4 | Edit-WUSshKey | 空のコメントの引数を保つ |  |
| TC-811c449b | Edit-WUSshKey | LiteralPathをワイルドカードとして解釈せずに使う |  |
| TC-b3c9c726 | Start-WUPSScriptAsAdmin | エンコードした管理者権限のスクリプトの呼び出しを作る |  |
| TC-d2fd95bd | Start-WUPSScriptAsAdmin | WhatIfではプロセスを起動しない |  |
| TC-2f26b29d | Start-WUPSScriptAsAdmin | ps1以外のファイルを拒否する |  |
| TC-87f43da3 | Start-WUPSScriptAsAdmin | LiteralPathをワイルドカードとして解釈せずに使う |  |

#### [StartupEntry.Tests.ps1](../../tests/unit/StartupEntry.Tests.ps1)

| ID | 対象 | 目的 | 入力 |
| --- | --- | --- | --- |
| TC-e0a24acc | Get-WUStartupEntry | 両方のスコープから、名前のある全ての項目を取得する |  |
| TC-d04f1b51 | Get-WUStartupEntry | レジストリの名前とスコープで、大文字と小文字を区別せずに絞り込む |  |
| TC-4db881e2 | Get-WUStartupEntry | 明示的に選んだ複数のスコープから項目を取得する |  |
| TC-6ad3ab25 | Get-WUStartupEntry | Runキーがないときは、何も出力しない |  |

#### [SystemArchitecture.Tests.ps1](../../tests/unit/SystemArchitecture.Tests.ps1)

| ID | 対象 | 目的 | 入力 |
| --- | --- | --- | --- |
| TC-3ce8ea20 | Get-SystemArchitecture | 環境がArm64を報告したときは、Arm64を返す |  |
| TC-c7e9a781 | Get-SystemArchitecture | 現在のオペレーティングシステムのアーキテクチャーを返す |  |
| TC-2b282ec4 | Format-FlutterSystemArchitectureString | Flutter向けに、サポートするシステムのアーキテクチャーを書式化する |  |
| TC-bfcb949c | Format-FlutterSystemArchitectureString | サポートしないシステムのアーキテクチャーを拒否する |  |

#### [ToolConfiguration.Tests.ps1](../../tests/unit/ToolConfiguration.Tests.ps1)

| ID | 対象 | 目的 | 入力 |
| --- | --- | --- | --- |
| TC-d0e3e6e4 | 開発ツールの構成 | メールアドレスが完全に一致するChromeのデータをエクスポートする |  |
| TC-c2117980 | 開発ツールの構成 | 既存のワイルドカードのホストより前に、SSHの構成を書き込む |  |
| TC-c154923f | 開発ツールの構成 | 実際のOpenSSHで、グローバルの既定より管理されたホストを優先する |  |
| TC-8d526fb4 | 開発ツールの構成 | WhatIfではSSHの書き込みを飛ばす |  |

#### [Update-WUProcessEnvironment.Tests.ps1](../../tests/unit/Update-WUProcessEnvironment.Tests.ps1)

| ID | 対象 | 目的 | 入力 |
| --- | --- | --- | --- |
| TC-c5bc93dd | Update-WUProcessEnvironment | WhatIfとConfirmをサポートする |  |
| TC-3b74640c | Update-WUProcessEnvironment | WhatIfでは現在のプロセスを更新しない |  |

#### [UriAndRandom.Tests.ps1](../../tests/unit/UriAndRandom.Tests.ps1)

| ID | 対象 | 目的 | 入力 |
| --- | --- | --- | --- |
| TC-5d54be18 | Join-WUUri | 相対の部分の解決にSystem.Uriを使う |  |
| TC-8e4a98cb | Join-WUUri | 相対の基のURIを拒否する |  |
| TC-a468941f | Convert-WUUri | 選んだURIの構成要素だけを削除する |  |
| TC-e14dac39 | Convert-WUUri | 変換のオプションを必須にする |  |
| TC-e28f145f | New-WURandomString | 要求できる最小の長さをサポートする |  |
| TC-5ae6d8f5 | New-WURandomString | 要求した長さと文字の集合で返す |  |
| TC-f501487a | New-WURandomString | 0の長さを拒否する |  |

#### [UsbDisk.Tests.ps1](../../tests/unit/UsbDisk.Tests.ps1)

| ID | 対象 | 目的 | 入力 |
| --- | --- | --- | --- |
| TC-b7853e1d | Repair-WUUsbDisk | オフラインの読み取り専用のUSBディスクをオンラインにし、書き込めるようにする |  |
| TC-ec87d801 | Repair-WUUsbDisk | オフラインのパーティションをオンラインにし、データパーティションだけにドライブ文字を割り当てる |  |
| TC-c4997e70 | Repair-WUUsbDisk | ディスク番号を指定しないときは、USBディスクだけを修復する |  |
| TC-619a11d6 | Repair-WUUsbDisk | パイプラインからディスクを番号で受け付ける |  |
| TC-f395c3ad | Repair-WUUsbDisk | USBで接続していないディスクを拒否する |  |
| TC-38fee7be | Repair-WUUsbDisk | 修復のプレビューでは何も変えない |  |
| TC-19e6353b | Format-WUUsbDisk | 既定で、ディスクをMBRのFAT32でフォーマットする |  |
| TC-bc5bf84a | Format-WUUsbDisk | 要求したファイルシステム、パーティションの形式、ドライブ文字及びラベルを渡す |  |
| TC-acf2caeb | Format-WUUsbDisk | 要求したときだけ、フォーマットしたボリュームを返す |  |
| TC-f0c0ce62 | Format-WUUsbDisk | USBで接続していないディスクを拒否する |  |
| TC-9dd1b6b5 | Format-WUUsbDisk | ディスク番号を指定しないときは、接続している唯一のUSBディスクをフォーマットする |  |
| TC-bb2007ce | Format-WUUsbDisk | ディスク番号を指定せず、複数のUSBディスクを接続しているときは、何もフォーマットしない |  |
| TC-892e81f7 | Format-WUUsbDisk | ディスク番号を指定せず、USBディスクも接続していないときは失敗する |  |
| TC-792ab994 | Format-WUUsbDisk | 実行中のWindowsのインストールを含むディスクを拒否する |  |
| TC-0239e99d | Format-WUUsbDisk | フォーマットのプレビューでは何も消去しない |  |
| TC-a6807835 | Initialize-WUUsbDiskVolume | パーティションのあるディスクを消去し、FAT32のパーティションを32000 MBに制限する |  |
| TC-6fa984d6 | Initialize-WUUsbDiskVolume | 空のディスクを、要求した形式、ドライブ文字及びラベルで初期化する |  |
| TC-4af80d50 | Initialize-WUUsbDiskVolume | Windowsがドライブ文字を割り当てないときは、フォーマットせずに失敗する |  |
| TC-42a83498 | New-WUBootableUsbDisk | ディスクをISOのラベルのFAT32でフォーマットし、ISOの内容をコピーする |  |
| TC-2889175b | New-WUBootableUsbDisk | ディスク番号を指定しないときは、接続している唯一のUSBディスクに書き込む |  |
| TC-8d5878c9 | New-WUBootableUsbDisk | ディスク番号を指定せず、複数のUSBディスクを接続しているときは、何もマウントしない |  |
| TC-7f78922f | New-WUBootableUsbDisk | 要求したときは、書き込んだボリュームを返す |  |
| TC-6342d65c | New-WUBootableUsbDisk | ISOにUEFIのブートローダーがないときは、ディスクを残し、イメージをマウント解除する |  |
| TC-3f983ac5 | New-WUBootableUsbDisk | コピーに失敗したときはイメージをマウント解除する |  |
| TC-463aaef8 | New-WUBootableUsbDisk | ISOイメージでないファイルを拒否する |  |
| TC-362f4bb7 | New-WUBootableUsbDisk | USBで接続していないディスクを拒否する |  |
| TC-d16d10b1 | New-WUBootableUsbDisk | 書き込みのプレビューでは、何もマウントせず、消去しない |  |
| TC-b4176d90 | Assert-WUIsoContent | コピー時に分割するので、大きすぎるWindowsイメージを受け付ける |  |
| TC-ccf9221b | Assert-WUIsoContent | FAT32が保存できないほかのファイルを拒否する |  |
| TC-9fa45869 | Assert-WUIsoContent | USBディスクに収まらない内容を拒否する |  |
| TC-4fe93437 | Copy-WUIsoContent | ファイルとディレクトリを相対パスごとコピーする |  |
| TC-793ac9dc | Copy-WUIsoContent | FAT32が保存できないファイルは、コピーせずに分割する |  |

#### [UsbDiskImage.Tests.ps1](../../tests/unit/UsbDiskImage.Tests.ps1)

| ID | 対象 | 目的 | 入力 |
| --- | --- | --- | --- |
| TC-f2ed07eb | USBディスクへのrawイメージの書き込み | WhatIfでは、USBディスクを探さず、書き込まない |  |
| TC-13cd93fa | USBディスクへのrawイメージの書き込み | シリアルが一致しないときは、ディスクを開く前に止める |  |

#### [UserDataRemoval.Tests.ps1](../../tests/unit/UserDataRemoval.Tests.ps1)

| ID | 対象 | 目的 | 入力 |
| --- | --- | --- | --- |
| TC-d4803886 | Remove-WUVisualStudioCodeUserData | &lt;Product&gt;のユーザーデータだけを削除する | Insiders=$false, Other=Code - Insiders, Product=Code<br>Insiders=$true, Other=Code, Product=Code - Insiders |
| TC-e463b5d1 | Remove-WUVisualStudioCodeUserData | VS Codeの実行中は、ユーザーデータを残す |  |
| TC-0cdbf148 | Remove-WUVisualStudioCodeUserData | ディレクトリのリンクを拒否し、リンク先のディレクトリを残す |  |
| TC-38ab059e | Remove-WUVisualStudioCodeUserData | ユーザーデータがなくても成功する |  |
| TC-d38da0ad | Remove-WUVisualStudioCodeUserData | WhatIfでは何も削除しない |  |
| TC-29f4df11 | Remove-WUAndroidEmulator | 実行していない仮想デバイスを削除する |  |
| TC-ee082ad5 | Remove-WUAndroidEmulator | エミュレーターが実行している仮想デバイスを残す |  |
| TC-7ab1479b | Remove-WUAndroidEmulator | avdmanagerがオプションとして読む名前を拒否する |  |
| TC-0e32bba4 | Remove-WUAndroidEmulator | WhatIfでは何も削除しない |  |
| TC-ba88bfe5 | Import-WUCertificateAuthority | 信頼されたルートのストアを変えずに、&lt;Case&gt;を拒否する | テストの実行時に決まる |
| TC-5f4befd3 | Import-WUCertificateAuthority | WhatIfでは何もインポートしない |  |

#### [Windows11Settings.Tests.ps1](../../tests/unit/Windows11Settings.Tests.ps1)

| ID | 対象 | 目的 | 入力 |
| --- | --- | --- | --- |
| TC-edf179c4 | Set-WUJapaneseKeyboardLayout | &lt;Layout&gt;の物理キーボード用に日本語IMEを構成する | Identifier=PCAT_101KEY, LayerDriver=kbd101.dll, Layout=US, LayoutFile=KBDUS.DLL, Subtype=0<br>Identifier=PCAT_106KEY, LayerDriver=kbd106.dll, Layout=Japanese, LayoutFile=KBDJPN.DLL, Subtype=2 |
| TC-1f090191 | Set-WUJapaneseKeyboardLayout | レイアウトの変更のプレビューでは、レジストリの値と言語を残す |  |

#### [WindowsAutoLogon.Tests.ps1](../../tests/unit/WindowsAutoLogon.Tests.ps1)

| ID | 対象 | 目的 | 入力 |
| --- | --- | --- | --- |
| TC-1e7bd6af | Windowsの自動サインインの構成 | パスワードを読まず、見せずに、有効なアカウントの情報を返す |  |
| TC-f4939c67 | Windowsの自動サインインの構成 | アカウントの値がないときは、無効の状態を返す |  |
| TC-630e1494 | Windowsの自動サインインの構成 | 選んだアカウントの自動サインインを、安全な資格情報で有効にする |  |
| TC-90b5d694 | Windowsの自動サインインの構成 | ローカルアカウントを有効にするときに、古いドメインを削除する |  |
| TC-265bb306 | Windowsの自動サインインの構成 | 有効化のプレビューでは、アカウントの情報と資格情報を残す |  |
| TC-2e3ab059 | Windowsの自動サインインの構成 | PassThruで有効にしたときは、パスワードを除いて、結果のアカウントの状態を返す |  |
| TC-92ff5f3f | Windowsの自動サインインの構成 | 自動サインインを無効にし、そのアカウントと資格情報を削除する |  |
| TC-e66b5ed7 | Windowsの自動サインインの構成 | 無効化のプレビューでは、アカウントの情報と資格情報を残す |  |
| TC-0887c16d | Windowsの自動サインインの構成 | PassThruで無効にしたときは、パスワードを除いて、結果の無効の状態を返す |  |
| TC-f69cf0ba | Set-WUAutoLogonPassword | WhatIfでは、WindowsのLSA APIを読み込まず、呼ばない |  |

#### [WindowsPreferenceSettings.Tests.ps1](../../tests/unit/WindowsPreferenceSettings.Tests.ps1)

| ID | 対象 | 目的 | 入力 |
| --- | --- | --- | --- |
| TC-c265dc5d | Windowsの好みの設定 &gt; Set-WUKeyboardRepeat | 遅延&lt;Delay&gt;と速度&lt;Speed&gt;を保存する | Delay=0, Speed=0<br>Delay=3, Speed=31 |
| TC-3077e733 | Windowsの好みの設定 &gt; Set-WUKeyboardRepeat | 遅延&lt;Delay&gt;と速度&lt;Speed&gt;を拒否する | Delay=4, Speed=0<br>Delay=0, Speed=32 |
| TC-73420fa8 | Windowsの好みの設定 &gt; Set-WUPointerSpeed | マウスの速度&lt;Speed&gt;を保存する | Speed=1<br>Speed=20 |
| TC-44acba6f | Windowsの好みの設定 &gt; Set-WUPointerSpeed | 高精度タッチパッドの速度をユーザーのレジストリに保存する |  |
| TC-003f35c4 | Windowsの好みの設定 &gt; Set-WUPointerSpeed | 速度&lt;Speed&gt;を拒否する | Speed=0<br>Speed=21 |
| TC-1333a6dc | Windowsの好みの設定 &gt; Set-WUWheelScrollLines | &lt;Lines&gt;行を保存する | Lines=0<br>Lines=100 |
| TC-c31f9cde | Windowsの好みの設定 &gt; Set-WUWheelScrollLines | 101行を拒否する |  |
| TC-0b6eb7d8 | Windowsの好みの設定 | クライアント領域のアニメーション&lt;Enabled&gt;を&lt;Expected&gt;として保存する | Enabled=$true, Expected=1<br>Enabled=$false, Expected=0 |
| TC-0380168f | Windowsの好みの設定 | &lt;Command&gt;を&lt;Value&gt;で実行したときは、&lt;Name&gt; = &lt;Expected&gt;を保存する | Command=Set-WUExplorerFileExtensions, Expected=0, Name=HideFileExt, Value=$true<br>Command=Set-WUExplorerFileExtensions, Expected=1, Name=HideFileExt, Value=$false<br>Command=Set-WUExplorerHiddenFiles, Expected=1, Name=Hidden, Value=$true<br>Command=Set-WUExplorerHiddenFiles, Expected=2, Name=Hidden, Value=$false |
| TC-65244a2e | Windowsの好みの設定 | 操作がないときのロックのポリシーを無効にする |  |
| TC-d0a0c17c | Windowsの好みの設定 | Windows Updateの自動インストールを予約する |  |
| TC-9e7fa3bc | Windowsの好みの設定 &gt; Enable-WUSleep | &lt;PowerSource&gt;のスリープのタイムアウトを&lt;Minutes&gt;分に設定する | Expected=@(standby-timeout-ac), Minutes=1, PowerSource=AC<br>Expected=@(standby-timeout-dc), Minutes=1440, PowerSource=Battery<br>Expected=@(standby-timeout-ac, standby-timeout-dc), Minutes=30, PowerSource=Both |
| TC-f4e0cabf | Windowsの好みの設定 &gt; Enable-WUSleep | &lt;Minutes&gt;分を拒否する | Minutes=0<br>Minutes=1441 |
| TC-360f3e27 | Windowsの好みの設定 | &lt;Command&gt;をWhatIfで実行したときは、何も変えない | Command=Set-WUKeyboardRepeat, Parameters=Hashtable<br>Command=Set-WUPointerSpeed, Parameters=Hashtable<br>Command=Set-WUPointerSpeed, Parameters=Hashtable<br>Command=Set-WUWheelScrollLines, Parameters=Hashtable<br>Command=Set-WUWindowsAnimation, Parameters=Hashtable<br>Command=Set-WUExplorerFileExtensions, Parameters=Hashtable<br>Command=Set-WUExplorerHiddenFiles, Parameters=Hashtable<br>Command=Disable-WUAutomaticLock, Parameters=Hashtable<br>Command=Enable-WUAutomaticUpdate, Parameters=Hashtable<br>Command=Enable-WUSleep, Parameters=Hashtable |

#### [WindowsUpdateCommands.Tests.ps1](../../tests/unit/WindowsUpdateCommands.Tests.ps1)

| ID | 対象 | 目的 | 入力 |
| --- | --- | --- | --- |
| TC-2d2d4ac1 | Windows Updateのコマンド | &lt;Available&gt;の更新があるときは、&lt;Expected&gt;を報告する | Available=feature, Expected=$true<br>Available=only quality, Expected=$false |
| TC-572850ea | Windows Updateのコマンド | 排他的な更新を、順序を変えずにそれぞれのバッチに入れる |  |
| TC-fa8d2859 | Windows Updateのコマンド | WhatIfでは、更新を検索せず、インストールしない |  |
| TC-053aaa96 | USBのファイルシステムの読み取り専用の確認 | &lt;FileSystem&gt;には読み取り専用の確認を使う | FileSystem=FAT32<br>FileSystem=exFAT |

#### [WingetInstallers.Tests.ps1](../../tests/unit/WingetInstallers.Tests.ps1)

| ID | 対象 | 目的 | 入力 |
| --- | --- | --- | --- |
| TC-47b7ceda | WinGetパッケージのインストーラー | &lt;Installer&gt;で&lt;PackageId&gt;をインストールする | テストの実行時に決まる |
| TC-64b014a5 | WinGetパッケージのインストーラー | &lt;Installer&gt; -&lt;IdParameter&gt;で、パッケージの別のリリースをインストールする | テストの実行時に決まる |
| TC-7fcc3f42 | WinGetパッケージのインストーラー | &lt;Installer&gt;をWhatIfで実行したときは、何もインストールしない | テストの実行時に決まる |

### 統合テスト

#### [AndroidScreenshot.Tests.ps1](../../tests/integration/AndroidScreenshot.Tests.ps1)

| ID | 対象 | 目的 | 入力 |
| --- | --- | --- | --- |
| TC-5dfd72d7 | Androidのスクリーンショット | スクリーンショットの正確なバイト列を保存し、Forceなしではファイルを置き換えない |  |
| TC-63296ea0 | Androidのスクリーンショット | デバイスが画像を返さないときは、ファイルを残さない |  |
| TC-772554b7 | Androidのスクリーンショット | 要求した数のスクリーンショットを保存する |  |
| TC-66b9da4f | Androidのスクリーンショット | WhatIfでは何も保存しない |  |

#### [ArchiveExtraction.Tests.ps1](../../tests/integration/ArchiveExtraction.Tests.ps1)

| ID | 対象 | 目的 | 入力 |
| --- | --- | --- | --- |
| TC-333d1fa8 | tarによるアーカイブの展開 | 完全なtarアーカイブを展開し、1個の項目を選んで展開できる |  |

#### [BrowserAndEditorProfiles.Tests.ps1](../../tests/integration/BrowserAndEditorProfiles.Tests.ps1)

| ID | 対象 | 目的 | 入力 |
| --- | --- | --- | --- |
| TC-a784d911 | Chromeのプロファイル | &lt;Source&gt;からサインインしたアドレスを読む | Expected=person@example.com, Profile=Default, Source=the account list<br>Expected=Work@Example.com, Profile=Profile 2, Source=the sync user name |
| TC-6028958f | Chromeのプロファイル | 有効なアドレスのないプロファイルには何も返さない |  |
| TC-b5d2dc5a | Chromeのプロファイル | そのアドレスでサインインしたユーザープロファイルだけを、大文字と小文字を区別せずに見つける |  |
| TC-37248fd6 | Chromeのプロファイル | &lt;File&gt;のファイルをエクスポートし、Forceなしでは既存のエクスポートを置き換えない | Command=Export-WUChromeBookmark, File=Bookmarks<br>Command=Export-WUChromePreference, File=Preferences |
| TC-90f104a3 | Get-WUVisualStudioCodeExtension | &lt;Edition&gt;の拡張機能を一覧にする（&lt;Detail&gt;） | Detail=by name, Edition=stable, Expected=@(stable.one, stable.two), Parameters=Hashtable<br>Detail=with versions, Edition=stable, Expected=@(stable.one@1.2.3, stable.two@4.5.6), Parameters=Hashtable<br>Detail=by name, Edition=Insiders, Expected=@(insiders.one, insiders.two), Parameters=Hashtable |
| TC-db66f114 | New-WUTimestampDirectory | 作った順に並ぶ、ローカル時刻の名前のディレクトリを作る |  |
| TC-21121eaa | New-WUTimestampDirectory | WhatIfでは何も作らない |  |
| TC-a8e0db6e | Test-WUArchive | &lt;Case&gt;について&lt;Expected&gt;を報告する | Case=a valid archive, Expected=$true, File=Valid<br>Case=a damaged archive, Expected=$false, File=Broken |
| TC-81d09dc5 | Test-WUArchive | ディレクトリを拒否する |  |

#### [ContentCommandBehavior.Tests.ps1](../../tests/integration/ContentCommandBehavior.Tests.ps1)

| ID | 対象 | 目的 | 入力 |
| --- | --- | --- | --- |
| TC-4198f4ce | コンテンツコマンドの優先順位 | 組み込みのコマンドレットより先にPSWinUtilの関数を使う |  |
| TC-8fb441a1 | コンテンツコマンドの優先順位 | 元のコンテンツのコマンドレットのパラメーター名を保つ |  |
| TC-53e60d6c | Get-Contentの既定のUTF-8 | Encodingを省略したときは、BOMのないUTF-8で読む |  |
| TC-2740cdef | Get-Contentの既定のUTF-8 | 明示したエンコードの指定を残す |  |
| TC-31e75b39 | Set-Contentの既定のUTF-8とLF | BOMのないUTF-8とLFで書き込む |  |
| TC-00b33b88 | Set-Contentの既定のUTF-8とLF | WhatIfでは書き込まない |  |
| TC-cd20126f | Set-Contentの既定のUTF-8とLF | 明示したUTF-8以外のエンコードを残す |  |
| TC-301875b9 | Add-Contentの既定のUTF-8とLF | まだ存在しないファイルを作る |  |
| TC-afd092c3 | Add-Contentの既定のUTF-8とLF | エスケープしたワイルドカードのパスで選んだ新しいファイルを正規化する |  |
| TC-ef7477f9 | Add-Contentの既定のUTF-8とLF | 別の対象がまだ存在しなくても、既存の対象を変換する |  |
| TC-fac9958e | Add-Contentの既定のUTF-8とLF | パイプラインで渡したファイルパスを、追記の前に変換する |  |
| TC-6af7df74 | Add-Contentの既定のUTF-8とLF | ExistingTargetが&lt;ExistingTarget&gt;のとき、別のディレクトリのパイプラインの相対パスを正規化する | ExistingTarget=$true<br>ExistingTarget=$false |
| TC-f66e19e7 | Add-Contentの既定のUTF-8とLF | 既存のUnicodeの内容を変換し、UTF-8とLFで追記する |  |
| TC-8fd9a9ed | Add-Contentの既定のUTF-8とLF | ExistingTargetが&lt;ExistingTarget&gt;のとき、PassThruが場所を変えた後に、書き込んだ対象を正規化する | ExistingTarget=$true<br>ExistingTarget=$false |
| TC-d84b02bf | Add-Contentの既定のUTF-8とLF | Forceで読み取り専用のファイルに追記し、その属性を戻す |  |
| TC-5b924464 | コンテンツのファイル属性の復元 | 現在のほかの属性を置き換えずに、ReadOnlyを戻す |  |
| TC-d06f0616 | Out-Fileの既定のUTF-8とLF | 書式の初期化に失敗したときは、ファイルを閉じてReadOnlyを戻す |  |
| TC-09dbbf00 | Out-Fileの既定のUTF-8とLF | 書式化した文字列をBOMのないUTF-8とLFで書き込む |  |
| TC-7dd34070 | Out-Fileの既定のUTF-8とLF | 直接渡したInputObjectを書き込む |  |
| TC-a174f2a4 | Out-Fileの既定のUTF-8とLF | 既存のUnicodeのファイルに追記し、変換する |  |
| TC-3c1ed34a | Out-Fileの既定のUTF-8とLF | Forceで読み取り専用のファイルに追記し、その属性を戻す |  |
| TC-f680af1a | Out-Fileの既定のUTF-8とLF | WhatIfでは書き込まない |  |
| TC-2e10c0df | Out-Fileの既定のUTF-8とLF | NoNewlineでは、行の区切りなしで書き込む |  |
| TC-d5cf12be | Out-Fileの既定のUTF-8とLF | 明示したUTF-8以外のエンコードを残す |  |
| TC-a9c87a28 | Out-Fileの既定のUTF-8とLF | NoClobberでは既存のファイルを置き換えない |  |
| TC-5c3957d9 | コマンドのオーバーライドの状態 | モジュールのインポート時に全てのプロキシを置く |  |
| TC-80e4085b | コマンドのオーバーライドの状態 | 無効にしたコマンドには元のコマンドレットを解決する |  |
| TC-318d839c | コマンドのオーバーライドの状態 | 名前を指定しなかった全てのコマンドを残す |  |
| TC-a27f7ad4 | コマンドのオーバーライドの状態 | 複数のコマンドを一度に無効にする |  |
| TC-ed07c2e0 | コマンドのオーバーライドの状態 | 無効にした後にプロキシを再び置く |  |
| TC-48c22221 | コマンドのオーバーライドの状態 | 同じ状態を再び要求したときは、状態を保つ |  |
| TC-39de9e8c | コマンドのオーバーライドの状態 | WhatIfではプロキシを残す |  |
| TC-a4d760e0 | コマンドのオーバーライドの状態 | PSWinUtilがオーバーライドしないコマンドを拒否する |  |
| TC-690fd950 | コマンドのオーバーライドの状態 | Get-Contentのオーバーライドを無効にしている間は、元の既定のエンコードで読む |  |
| TC-cc0ed793 | コマンドのオーバーライドの状態 | Set-Contentのオーバーライドを無効にしている間は、元のコマンドレットと同じく書き込む |  |
| TC-a7e419b9 | コマンドのオーバーライドの状態 | Add-Contentのオーバーライドを無効にしている間は、元のコマンドレットと同じく追記する |  |
| TC-bfc6932d | コマンドのオーバーライドの状態 | Out-Fileのオーバーライドを無効にしている間は、元のコマンドレットと同じく書き込む |  |

#### [ContentCommandOverrides.Tests.ps1](../../tests/integration/ContentCommandOverrides.Tests.ps1)

| ID | 対象 | 目的 | 入力 |
| --- | --- | --- | --- |
| TC-c5be0c41 | コンテンツコマンドのオーバーライドの統合 | 修飾されていないコンテンツコマンドにはプロキシを使う |  |
| TC-e18da8ed | コンテンツコマンドのオーバーライドの統合 | モジュールを再びインポートしたときは、全てのプロキシを戻す |  |
| TC-cac06caa | コンテンツコマンドのオーバーライドの統合 | 全ての書き込みのコマンドで、BOMのないUTF-8とLFで書き込む |  |

#### [CudnnCatalog.NetworkIntegration.Tests.ps1](../../tests/integration/CudnnCatalog.NetworkIntegration.Tests.ps1)

| ID | 対象 | 目的 | 入力 |
| --- | --- | --- | --- |
| TC-c79c779f | NVIDIA cuDNNの発行元のマニフェスト | リリース&lt;Version&gt;の、CUDA &lt;CudaMajor&gt;のWindowsのパッケージを選ぶ | CudaMajor=12, Version=8.9.7.29<br>CudaMajor=13, Version=9.29.0 |
| TC-ea99d4e8 | NVIDIA cuDNNの発行元のマニフェスト | フラットなマニフェストにない、要求したCUDAの種類を拒否する |  |

#### [DefaultBrowserDownload.Tests.ps1](../../tests/integration/DefaultBrowserDownload.Tests.ps1)

| ID | 対象 | 目的 | 入力 |
| --- | --- | --- | --- |
| TC-b689182c | Invoke-WUDefaultBrowserDownload | Uriからファイル名を取得する |  |
| TC-8d419730 | Invoke-WUDefaultBrowserDownload | Uriにファイルの部分がないときは、FileNameを必須にする |  |
| TC-ca7870d2 | Invoke-WUDefaultBrowserDownload | 末端の名前でないFileNameを拒否する |  |
| TC-bea5ca74 | Invoke-WUDefaultBrowserDownload | 既存のダウンロードディレクトリを必須にする |  |
| TC-bff65b65 | Invoke-WUDefaultBrowserDownload | 対象のファイルがあるときは、Forceを必須にする |  |
| TC-9f04e9b3 | Invoke-WUDefaultBrowserDownload | 対象を1回だけ確認し、ShouldProcessの後に現れたファイルを残す |  |
| TC-ea8e6d11 | Invoke-WUDefaultBrowserDownload | WhatIfでは、ブラウザーのダウンロードを開始しない |  |
| TC-60222201 | Invoke-WUDefaultBrowserDownload | 完成したファイルのパスを返す |  |
| TC-774538c7 | Invoke-WUDefaultBrowserDownload | Forceのときだけ既存の対象を置き換える |  |
| TC-537f87f9 | Invoke-WUDefaultBrowserDownload | 開始の前に、ブラウザーの途中までのファイルを削除する |  |
| TC-4ac9839a | Invoke-WUDefaultBrowserDownload | ブラウザーの途中までのファイルがなくなったときは、ロックされていても対象を返す |  |
| TC-a6db6054 | Invoke-WUDefaultBrowserDownload | 途中までのダウンロードが増え続ける間は、タイムアウトを戻す |  |
| TC-0c52c89c | Invoke-WUDefaultBrowserDownload | 空でない途中までのファイルを初めて観測したときは、タイムアウトを戻す |  |
| TC-6bfabcd3 | Invoke-WUDefaultBrowserDownload | 途中までのファイルが縮んで元のサイズまで増えたときは、タイムアウトを戻さない |  |
| TC-2e8f56ea | Invoke-WUDefaultBrowserDownload | 途中までのファイルが同じサイズで再び現れたときは、タイムアウトを戻さない |  |
| TC-0ae45d9a | Invoke-WUDefaultBrowserDownload | 対象のファイルが作られないときは、タイムアウトする |  |

#### [DevelopmentVersions.NetworkIntegration.Tests.ps1](../../tests/integration/DevelopmentVersions.NetworkIntegration.Tests.ps1)

| ID | 対象 | 目的 | 入力 |
| --- | --- | --- | --- |
| TC-21c12c72 | 開発ツールのバージョンカタログ | 数字のリビジョンを持つ公開済みのRubyInstallerのバージョンを見つける |  |

#### [DirectoryOperations.Tests.ps1](../../tests/integration/DirectoryOperations.Tests.ps1)

| ID | 対象 | 目的 | 入力 |
| --- | --- | --- | --- |
| TC-8a28f0db | Clear-WUDirectory | 隠しファイルと読み取り専用のファイルを含む全ての項目を削除し、ディレクトリを残す |  |
| TC-cb7cea3f | Clear-WUDirectory | リンク先のディレクトリに触れずに、ディレクトリの中のディレクトリのリンクを削除する |  |
| TC-5cd3f31a | Clear-WUDirectory | WhatIfでは何も削除しない |  |
| TC-bb9282ed | Clear-WUDirectory | 何かを削除する前に、&lt;Kind&gt;を拒否する | Kind=volume root<br>Kind=directory link<br>Kind=file |
| TC-e9922ec6 | Merge-WUDirectory | Overwriteなしでは、足りないファイルを追加し、コピー先の既存のファイルを残す |  |
| TC-b0e7d09f | Merge-WUDirectory | Overwriteでは、コピー先の既存のファイルを置き換え、コピー先だけにあるファイルを残す |  |
| TC-f725361b | Merge-WUDirectory | 名前がコピー元の名前で始まる兄弟のコピー先を受け付ける |  |
| TC-f8d8019d | Merge-WUDirectory | &lt;Case&gt;のコピー先を拒否する | Case=the source, Relative=&#39;&#39;<br>Case=inside the source, Relative=nested\\copy |
| TC-e2b7a32a | Merge-WUDirectory | robocopyの失敗を報告する |  |
| TC-7c2d3430 | Merge-WUDirectory | WhatIfでは何もコピーしない |  |
| TC-89cefe05 | バッチコマンドの引数 | &lt;Value&gt;をそのままバッチファイルに渡す | Value=plain<br>Value=two words<br>Value=a&amp;b<br>Value=a&lt;b<br>Value=a&gt;b<br>Value=a&#124;b<br>Value=a^b<br>Value=(group)<br>Value=C:\\Program Files\\tool.exe |
| TC-669060d6 | バッチコマンドの引数 | 空の引数を1個の引数として残す |  |
| TC-3d20e72d | バッチコマンドの引数 | cmd.exeが展開又は誤読する&lt;Name&gt;を拒否する | Name=a double quote, Value=say &quot;hi&quot;<br>Name=a percent sign, Value=%PATH%<br>Name=an exclamation mark, Value=hello!<br>Name=a control character, Value=tab	here<br>Name=a trailing backslash, Value=C:\\folder\\ |
| TC-118fd84f | バッチコマンドの引数 | cmd.exeが展開するコマンドのパスを拒否する |  |

#### [DockerDaemon.Tests.ps1](../../tests/integration/DockerDaemon.Tests.ps1)

| ID | 対象 | 目的 | 入力 |
| --- | --- | --- | --- |
| TC-456d5469 | WindowsランナーのDocker | 実際のデーモンでコンテナーを一覧にする |  |
| TC-8890c7bf | WindowsランナーのDocker | WhatIfでは名前付きボリュームを残し、確認したときは削除する |  |

#### [DockerLogin.Tests.ps1](../../tests/integration/DockerLogin.Tests.ps1)

| ID | 対象 | 目的 | 入力 |
| --- | --- | --- | --- |
| TC-9006e1b3 | Connect-WUDockerArtifactory | トークンを、BOMのないUTF-8で標準入力に渡す |  |
| TC-0e3b9e18 | Connect-WUDockerArtifactory | サインインの失敗を報告する |  |
| TC-b7cdd399 | Connect-WUDockerArtifactory | WhatIfではサインインを開始しない |  |

#### [DownloadResponseServer.Tests.ps1](../../tests/integration/DownloadResponseServer.Tests.ps1)

| ID | 対象 | 目的 | 入力 |
| --- | --- | --- | --- |
| TC-3f17d842 | HTTPダウンロードの応答サーバーの統合 | サーバーを止めずに、64ビットの範囲外のオフセットを拒否する |  |

#### [EnvironmentSettingFile.Tests.ps1](../../tests/integration/EnvironmentSettingFile.Tests.ps1)

| ID | 対象 | 目的 | 入力 |
| --- | --- | --- | --- |
| TC-b9f5f81e | 公開コマンドによる環境設定ファイル | リテラルのデータファイルを、選んだ各スコープに読み込む |  |
| TC-6e6f6608 | 公開コマンドによる環境設定ファイル | ワイルドカードのパスを読み込み、設定を適用せずにプレビューする |  |
| TC-8175a97e | 公開コマンドによる環境設定ファイル | 値を一つも適用せずに、無効なデータ&lt;Data&gt;を拒否する | Data=&#39;not a hashtable&#39;<br>Data=@{ &#39;INVALID=NAME&#39; = &#39;value&#39; }<br>Data=@{ INVALID_VALUE = 123 } |
| TC-5d1b8346 | 公開コマンドによる環境設定ファイル | 存在しないファイルを拒否する |  |
| TC-9d459530 | 公開コマンドによる環境設定ファイル | サポートしない拡張子のファイルを拒否する |  |

#### [EnvironmentVariable.Machine.Tests.ps1](../../tests/integration/EnvironmentVariable.Machine.Tests.ps1)

| ID | 対象 | 目的 | 入力 |
| --- | --- | --- | --- |
| TC-5d071952 | コンピューターの環境変数の統合 | コンピューターの環境変数を設定する |  |
| TC-703036d1 | コンピューターの環境変数の統合 | &lt;Kind&gt;のコンピューターの値を保存し、読む | Expand=$true, Kind=ExpandString, Value=%SystemRoot%\\System32<br>Expand=$false, Kind=String, Value=100% |
| TC-2982732c | コンピューターの環境変数の統合 | コンピューターの環境変数を取得する |  |
| TC-c95de961 | コンピューターの環境変数の統合 | コンピューターの環境変数を削除する |  |
| TC-fac93847 | コンピューターの環境変数の統合 | nullの値でコンピューターの環境変数を削除する |  |

#### [EnvironmentVariable.Process.Tests.ps1](../../tests/integration/EnvironmentVariable.Process.Tests.ps1)

| ID | 対象 | 目的 | 入力 |
| --- | --- | --- | --- |
| TC-f957c878 | プロセスの環境変数の統合 | プロセスの環境変数を設定する |  |
| TC-014524d0 | プロセスの環境変数の統合 | プロセスの環境変数を取得する |  |
| TC-56326863 | プロセスの環境変数の統合 | プロセスの環境変数を削除する |  |
| TC-d93fe945 | プロセスの環境変数の統合 | nullの値でプロセスの環境変数を削除する |  |

#### [EnvironmentVariable.User.Tests.ps1](../../tests/integration/EnvironmentVariable.User.Tests.ps1)

| ID | 対象 | 目的 | 入力 |
| --- | --- | --- | --- |
| TC-c32e12ef | ユーザーの環境変数の統合 | Windowsのユーザーの環境ブロックで、&lt;Kind&gt;のユーザーの値を再読み込みする | Expand=$true, Kind=ExpandString<br>Expand=$false, Kind=String |
| TC-79e850f8 | ユーザーの環境変数の統合 | ユーザーの環境変数を設定する |  |
| TC-7f4e77a9 | ユーザーの環境変数の統合 | 参照を展開可能な値として保存し、展開していない保存した状態を返す |  |
| TC-15b226ec | ユーザーの環境変数の統合 | 展開可能な値を、通常の&lt;Value&gt;の値で置き換える | Value=100%<br>Value=C:\\Tools |
| TC-15f16938 | ユーザーの環境変数の統合 | 永続的な参照を、古いプロセスの値ではなく保存したユーザーの値で展開する |  |
| TC-faafd644 | ユーザーの環境変数の統合 | &lt;InputKind&gt;の入力で、プロセスとユーザーから複数の変数を削除する | InputKind=array<br>InputKind=pipeline |
| TC-36b13ddb | ユーザーの環境変数の統合 | 複数の変数の永続的な削除をプレビューする |  |
| TC-bec855c1 | ユーザーの環境変数の統合 | WhatIfでは、永続的な状態を書き込まない |  |
| TC-338bc1a4 | ユーザーの環境変数の統合 | 通知の結果を出さずに、パイプラインの値を保存する |  |
| TC-4a563c09 | ユーザーの環境変数の統合 | 空の値でユーザーの環境変数を削除する |  |
| TC-0fbe6a29 | ユーザーの環境変数の統合 | ユーザーの環境変数を取得する |  |
| TC-de2f4866 | ユーザーの環境変数の統合 | ユーザーの環境変数を削除する |  |
| TC-5e5987bb | ユーザーの環境変数の統合 | nullの値でユーザーの環境変数を削除する |  |

#### [FileTreeContent.Tests.ps1](../../tests/integration/FileTreeContent.Tests.ps1)

| ID | 対象 | 目的 | 入力 |
| --- | --- | --- | --- |
| TC-378d182b | Get-WUFileTreeWithContent | ジャンクションを辿って同じディレクトリに戻らない |  |
| TC-a4daf8b5 | Get-WUFileTreeWithContent | デコードできないUTF-8をバイナリの内容として扱う |  |
| TC-3caf530a | Get-WUFileTreeWithContent | Pathを既定のパラメーターセットとして使う |  |
| TC-4d56a2e6 | Get-WUFileTreeWithContent | 正確な文字列の内容を持つ型付きのオブジェクトを返す |  |
| TC-2d2ea038 | Get-WUFileTreeWithContent | パスを指定しないときは、現在の場所を使う |  |
| TC-208d501e | Get-WUFileTreeWithContent | ディレクトリの入力に最小及び最大の深さを適用する |  |
| TC-7e45820f | Get-WUFileTreeWithContent | 直接指定したファイルは常に返す |  |
| TC-dc35858b | Get-WUFileTreeWithContent | パイプラインから複数のパスを受け付ける |  |
| TC-938b93fd | Get-WUFileTreeWithContent | ワイルドカードのPathの値を展開する |  |
| TC-ea516224 | Get-WUFileTreeWithContent | バイナリファイルにはnullの内容を返す |  |
| TC-390f7b53 | Get-WUFileTreeWithContent | 全ての項目の型について、エスケープしたXMLの断片を書き込む |  |
| TC-3243ac81 | Get-WUFileTreeWithContent | XMLで表せないファイルの内容を拒否する |  |
| TC-dd9738a1 | Get-WUFileTreeWithContent | パイプライン入力に、XMLのコンテナーを1個書き込む |  |
| TC-17a85278 | Get-WUFileTreeWithContent | 存在しないパスを拒否する |  |
| TC-badcf85c | Get-WUFileTreeWithContent | 無効な深さの範囲を拒否する |  |

#### [FlutterRelease.NetworkIntegration.Tests.ps1](../../tests/integration/FlutterRelease.NetworkIntegration.Tests.ps1)

| ID | 対象 | 目的 | 入力 |
| --- | --- | --- | --- |
| TC-78763627 | Flutterのリリースメタデータの統合 | 公開済みの&lt;Channel&gt;のWindows SDKのアーカイブを解決する | Channel=stable<br>Channel=beta |

#### [FlutterSdk.Tests.ps1](../../tests/integration/FlutterSdk.Tests.ps1)

| ID | 対象 | 目的 | 入力 |
| --- | --- | --- | --- |
| TC-402748e7 | Get-WUFlutterSdkUrl | 選んだチャネルとアーキテクチャーの現在のリリースを返す |  |
| TC-60e889e3 | Get-WUFlutterSdkUrl | 特定のバージョンを選ぶときにチャネルを適用する |  |
| TC-93472ec5 | Get-WUFlutterSdkUrl | 現在のハッシュが別のアーキテクチャーのときは、一致するアーキテクチャーの最新のものを使う |  |
| TC-1b9c8457 | Get-WUFlutterSdkUrl | アーキテクチャーのメタデータのない古いリリースを、x64として扱う |  |
| TC-7da4fb3a | Get-WUFlutterSdkUrl | 要求したアーキテクチャーがないときは、別のアーキテクチャーを返さない |  |
| TC-891fc881 | Get-WUFlutterSdkUrl | サポートするWindowsのリリースアーカイブがないチャネルを拒否する | Channel=dev<br>Channel=master |
| TC-9e561824 | Get-WUFlutterSdkUrl | HTTPの要求の失敗を報告する |  |
| TC-957ef601 | Get-WUFlutterSdkUrl | 存在しないアーカイブのパスを報告する |  |
| TC-46a1b250 | Assert-WUFlutterSdkInstallation | コマンドの出力を表示し、終了コード0を受け付ける |  |
| TC-850aac23 | Assert-WUFlutterSdkInstallation | 0以外の終了コードを報告する |  |
| TC-e772f1f6 | Assert-WUFlutterSdkInstallation | 終了コードを成功の条件に使わずにレポートを表示できる |  |
| TC-d05fe948 | Install-WUFlutterSdk | WhatIfでは操作を開始しない |  |
| TC-60100cce | Install-WUFlutterSdk | 既定のインストールのプレビューでは、それを作らない |  |
| TC-4cb3db68 | Install-WUFlutterSdk | コピー先のパスが既存のファイルのときは失敗する |  |
| TC-9e9ee639 | Install-WUFlutterSdk | Flutterのパスが既存のファイルのときは失敗する |  |
| TC-40452829 | Install-WUFlutterSdk | パッケージをインストールし、ユーザーのPATHを構成し、プロセスを更新し、SDKのコマンドを実行する |  |
| TC-1fbeac8e | Install-WUFlutterSdk | SDKのコマンドが成功した後に、既存のインストールを置き換える |  |
| TC-a1bf2973 | Install-WUFlutterSdk | 古いSDKのバックアップの削除に失敗したときも、新しいインストールを残す |  |
| TC-5e38f1ba | Install-WUFlutterSdk | 展開したSDKを配置できないときは、既存のインストールを残す |  |
| TC-059e18a6 | Install-WUFlutterSdk | PATHの構成に失敗したときは、既存のインストールを戻す |  |
| TC-bfa7679e | Install-WUFlutterSdk | flutter versionに失敗したときは、既存のインストールを戻す |  |
| TC-430b291d | Install-WUFlutterSdk | dart versionに失敗したときは、既存のインストールを戻す |  |

#### [GeneralUtilities.Tests.ps1](../../tests/integration/GeneralUtilities.Tests.ps1)

| ID | 対象 | 目的 | 入力 |
| --- | --- | --- | --- |
| TC-19161536 | ファイルシステムのユーティリティの統合 | 一時ファイルと一時ディレクトリを変換し、確認する |  |
| TC-aeb484f0 | PowerShellのパーサーの統合 | 有効な一時スクリプトと無効な一時スクリプトを解析する |  |
| TC-2d36a6c1 | URIとランダムな文字列の統合 | ネットワークに接続せずにSystem.Uriを使う |  |
| TC-48fa080b | URIとランダムな文字列の統合 | 必要な形式のランダムな文字列を作る |  |
| TC-9204669b | 管理者スクリプトの検証の統合 | UACの画面を開かずにスクリプトを検証する |  |

#### [Get-WUEnvironmentVariable.Tests.ps1](../../tests/integration/Get-WUEnvironmentVariable.Tests.ps1)

| ID | 対象 | 目的 | 入力 |
| --- | --- | --- | --- |
| TC-66ef1a23 | Get-WUEnvironmentVariable | 選んだスコープから変数を取得する |  |
| TC-8736162c | Get-WUEnvironmentVariable | パイプラインから複数の変数を取得する |  |
| TC-7679b8d1 | Get-WUEnvironmentVariable | 変数を、指定した順に複数のスコープから取得する |  |
| TC-46e42f30 | Get-WUEnvironmentVariable | 変数がないときは、値を返さない |  |
| TC-a353f654 | Get-WUEnvironmentVariable | 無効な環境変数の名前を拒否する |  |

#### [GitOperations.Tests.ps1](../../tests/integration/GitOperations.Tests.ps1)

| ID | 対象 | 目的 | 入力 |
| --- | --- | --- | --- |
| TC-8dab3835 | 一時リポジトリでのGitの操作 | コミットを作り、同じ名前のタグと共にブランチ名を返す |  |
| TC-b9fb9f64 | 一時リポジトリでのGitの操作 | 継承したエディターと省略形の設定があっても、実際の対話型のリベースを一時停止する |  |
| TC-e1b60d6c | 一時リポジトリでのGitの操作 | サブディレクトリから呼んだときは、リポジトリのルートに相対の除外のファイルを書き込む |  |
| TC-a4cb1d32 | 一時リポジトリでのGitの操作 | Allで、構成した全てのリモートから取得する |  |
| TC-d444ce06 | 一時リポジトリでのGitの操作 | 書き換えたブランチをリモートで置き換え、リモートが動いていたときは拒否する |  |
| TC-b0036954 | 一時リポジトリでのGitの操作 | Recurseで、選んだサブモジュール1個とその入れ子のサブモジュールをチェックアウトする |  |
| TC-3cde8d4f | 一時リポジトリでのGitの操作 | ハードリセットをWhatIfで実行したときは、作業ツリーの変更を残す |  |
| TC-ae14aa9b | 一時リポジトリでのGitの操作 | コミットの編集をWhatIfで実行したときは、リベースを開始しない |  |
| TC-bd5d20ff | 一時リポジトリでのGitの操作 | 選んだパスだけを、インデックスと作業ツリーでHEADに戻す |  |
| TC-52ee8f0a | 一時リポジトリでのGitの操作 &gt; ベアのリモート | 現在のブランチをpushし、WhatIfでは何もpushしない |  |
| TC-3db6ef43 | 一時リポジトリでのGitの操作 &gt; ベアのリモート | 現在のブランチをリモートのブランチに戻し、ローカルのコミットと変更を破棄する |  |
| TC-2528bbfc | 一時リポジトリでのGitの操作 &gt; ベアのリモート | 選んだリモートブランチだけを削除し、WhatIfでは何も削除しない |  |
| TC-7dee2a83 | 一時リポジトリでのGitの操作 | 選んだスタッシュだけを破棄する |  |
| TC-95966f3e | 一時リポジトリでのGitの操作 &gt; 資格情報の削除 | 1個のHTTPSのホストの保存した資格情報を削除し、ほかを残す |  |
| TC-c4d3213d | 一時リポジトリでのGitの操作 &gt; 資格情報の削除 | RemoveHelperSettingで、ローカルの資格情報ヘルパーの設定も削除する |  |
| TC-3863bec3 | 一時リポジトリでのGitの操作 &gt; 資格情報の削除 | &lt;Case&gt;を拒否し、保存した全ての資格情報を残す | Case=a URI that is not HTTPS, Uri=http://git.example.test/team/project.git<br>Case=a URI with user information, Uri=https://user@git.example.test/team/project.git<br>Case=a URI with a query, Uri=https://git.example.test/team/project.git?ref=main<br>Case=a URI with a fragment, Uri=https://git.example.test/team/project.git#readme |
| TC-e0741f1d | 一時リポジトリでのGitの操作 &gt; configuration | &lt;Command&gt;で、&lt;Scope&gt;の構成に&lt;Key&gt;を書き込む | Command=Invoke-WUGitConfigSetDefaultBranch, Expected=trunk, Key=init.defaultBranch, Parameters=Hashtable, Scope=global<br>Command=Invoke-WUGitConfigSetEmail, Expected=new@example.invalid, Key=user.email, Parameters=Hashtable, Scope=global<br>Command=Invoke-WUGitConfigSetUsername, Expected=New Name, Key=user.name, Parameters=Hashtable, Scope=global<br>Command=Invoke-WUGitConfigSetHttpBuffer, Expected=524288000, Key=http.postBuffer, Parameters=Hashtable, Scope=global<br>Command=Invoke-WUGitConfigEnablePruneFetch, Expected=true, Key=fetch.prune, Parameters=Hashtable, Scope=global<br>Command=Invoke-WUGitConfigEnableRebaseOnPull, Expected=true, Key=pull.rebase, Parameters=Hashtable, Scope=global<br>Command=Invoke-WUGitConfigUseCredentialManager, Expected=manager, Key=credential.helper, Parameters=Hashtable, Scope=global<br>Command=Invoke-WUGitConfigSetEmail, Expected=local@example.invalid, Key=user.email, Parameters=Hashtable, Scope=local<br>Command=Invoke-WUGitConfigEnableRebaseOnPull, Expected=true, Key=pull.rebase, Parameters=Hashtable, Scope=local<br>Command=Invoke-WUGitConfigEnableOriginAllFetch, Expected=+refs/heads/*:refs/remotes/origin/*, Key=remote.origin.fetch, Parameters=Hashtable, Scope=local |
| TC-012708c7 | 一時リポジトリでのGitの操作 &gt; コミットと作業ツリー | コミット、範囲及びコミットしていない変更のパッチを表示する |  |
| TC-d61a826b | 一時リポジトリでのGitの操作 &gt; コミットと作業ツリー | ステージした変更で直前のコミットを修正し、そのメッセージを残す |  |
| TC-dd8cadc1 | 一時リポジトリでのGitの操作 &gt; コミットと作業ツリー | 直前のコミットを取り消し、その変更をステージしたままにする |  |
| TC-8d0a1f08 | 一時リポジトリでのGitの操作 &gt; コミットと作業ツリー | コミットを新しいコミットで、又は作業ツリーだけで取り消す |  |
| TC-42720dd8 | 一時リポジトリでのGitの操作 &gt; コミットと作業ツリー | 追跡している変更と追跡していない変更をスタッシュし、一覧にし、表示し、戻す |  |
| TC-c7f25585 | 一時リポジトリでのGitの操作 &gt; コミットと作業ツリー | 別のブランチのコミットを適用し、競合時は停止、続行又は中止する |  |
| TC-56377fde | 一時リポジトリでのGitの操作 &gt; コミットと作業ツリー | 一時停止したリベースを続行又は中止する |  |
| TC-e8194ca5 | 一時リポジトリでのGitの操作 &gt; 更新したリモート | &lt;Command&gt;で、ローカルのコミットをリモートのブランチの上にリベースする | Command=Invoke-WUGitPullRebase, Parameters=Hashtable<br>Command=Invoke-WUGitRebaseBase, Parameters=Hashtable |
| TC-f371a65f | 一時リポジトリでのGitの操作 &gt; 更新したリモート | 基のブランチを早送りし、現在のブランチをその上にリベースする |  |
| TC-132aa77f | 一時リポジトリでのGitの操作 &gt; 更新したリモート | コミットしていない変更があるときは、基のブランチの更新を拒否する |  |
| TC-7ff2fa70 | 一時リポジトリでのGitの操作 &gt; 更新したリモート | ローカルにないコミットを、適用の前に取得する |  |
| TC-386d496c | 一時リポジトリでのGitの操作 &gt; 更新したリモート | 最新のコミットだけを複製し、後で全履歴を取得する |  |

#### [HttpDownloadResponses.Tests.ps1](../../tests/integration/HttpDownloadResponses.Tests.ps1)

| ID | 対象 | 目的 | 入力 |
| --- | --- | --- | --- |
| TC-d5fe03bc | HTTPダウンロードの転送の統合 | HttpClientとファイルシステムを通して、正確なバイト列をダウンロードする |  |
| TC-4fe7986a | HTTPダウンロードの転送の統合 | サーバーが&lt;Mode&gt;とき、途中までのファイルを完成させる | Mode=resume<br>Mode=ignore |
| TC-bf2f2c9f | HTTPダウンロードの転送の統合 | 転送中に接続が閉じた後は、自動で再開する |  |
| TC-c92264a1 | HTTPダウンロードの転送の統合 | &lt;Mode&gt;の後も、ファイルをロックしたままにせずに、保存したバイト列を残す | Mode=fail<br>Mode=invalid |
| TC-a7c6d8f2 | HTTPダウンロードの転送の統合 | WhatIfではファイルを作らない |  |

#### [HttpFileDownload.Tests.ps1](../../tests/integration/HttpFileDownload.Tests.ps1)

| ID | 対象 | 目的 | 入力 |
| --- | --- | --- | --- |
| TC-fc8b1ddd | 再開できるHTTPダウンロード | 1回中断した応答の後に再開する |  |
| TC-0c28f8fd | 再開できるHTTPダウンロード | 複数回の中断の後に、それぞれの新しい位置から再開する |  |
| TC-63f78cc4 | 再開できるHTTPダウンロード | 再開した応答がデータを書かないときは止まる |  |
| TC-2781f5c8 | 再開できるHTTPダウンロード | 要求を送る前に、コピー先の親としてのファイルを拒否する |  |
| TC-cc00b0f6 | 再開できるHTTPダウンロード | ダウンロードの前に、コピー先の足りない親ディレクトリを作る |  |

#### [InstallerExecutionPolicy.Tests.ps1](../../tests/integration/InstallerExecutionPolicy.Tests.ps1)

| ID | 対象 | 目的 | 入力 |
| --- | --- | --- | --- |
| TC-14817f96 | ウィンドウの各実行ポリシーでの1行のインストーラー | &lt;Policy&gt;でPSWinUtilをインストールし、モジュールは&lt;Import&gt; | Import=is blocked, Policy=Restricted<br>Import=is blocked, Policy=AllSigned<br>Import=loads, Policy=RemoteSigned<br>Import=loads, Policy=Unrestricted<br>Import=loads, Policy=Bypass |
| TC-399c77c8 | コンピューターとユーザーの実行ポリシーでのREADMEのインストールコマンド | &lt;Name&gt;とき、PSWinUtilをインストールし、新しいウィンドウで読み込む | CurrentUser=Undefined, GroupPolicy=$null, Loads=$true, LocalMachine=Restricted, Name=a new client has Restricted for the machine<br>CurrentUser=Undefined, GroupPolicy=$null, Loads=$true, LocalMachine=AllSigned, Name=the machine requires AllSigned<br>CurrentUser=AllSigned, GroupPolicy=$null, Loads=$true, LocalMachine=RemoteSigned, Name=the user requires AllSigned<br>CurrentUser=Restricted, GroupPolicy=$null, Loads=$true, LocalMachine=RemoteSigned, Name=the user has Restricted<br>CurrentUser=Bypass, GroupPolicy=$null, Loads=$true, LocalMachine=Restricted, Name=the user has Bypass<br>CurrentUser=Undefined, GroupPolicy=$null, Loads=$true, LocalMachine=Undefined, Name=no policy is set<br>CurrentUser=Restricted, GroupPolicy=RemoteSigned, Loads=$true, LocalMachine=Restricted, Name=Group Policy allows RemoteSigned over a Restricted user policy<br>CurrentUser=Undefined, GroupPolicy=AllSigned, Loads=$false, LocalMachine=RemoteSigned, Name=Group Policy requires AllSigned |

#### [Invoke-WUHttpFileDownload.NetworkIntegration.Tests.ps1](../../tests/integration/Invoke-WUHttpFileDownload.NetworkIntegration.Tests.ps1)

| ID | 対象 | 目的 | 入力 |
| --- | --- | --- | --- |
| TC-c8aecd74 | Google Android CLIサーバーを使うInvoke-WUHttpFileDownload | 1回のRangeの再開の後に、Android CLIを組み立て直す |  |
| TC-d5bb381c | Google Android CLIサーバーを使うInvoke-WUHttpFileDownload | 2回のRangeの再開の後に、Android CLIを組み立て直す |  |

#### [KeyboardRemapping.Tests.ps1](../../tests/integration/KeyboardRemapping.Tests.ps1)

| ID | 対象 | 目的 | 入力 |
| --- | --- | --- | --- |
| TC-10ad4ae7 | キーの割り当てを変えるコマンド | マッピングを1個追加、取得及び削除する |  |
| TC-1b815eed | キーの割り当てを変えるコマンド | WhatIfではマッピングを追加しない |  |

#### [MicrosoftStorePackages.NetworkIntegration.Tests.ps1](../../tests/integration/MicrosoftStorePackages.NetworkIntegration.Tests.ps1)

| ID | 対象 | 目的 | 入力 |
| --- | --- | --- | --- |
| TC-6ce26fa3 | Microsoft Storeのインストーラーパッケージ | Microsoft Storeのソースに&lt;Product&gt;を公開している | Product=ChatGPT, ProductId=9NT1R1C2HH7J<br>Product=LINE Desktop, ProductId=XPFCC4CD725961 |

#### [NativeCommand.Tests.ps1](../../tests/integration/NativeCommand.Tests.ps1)

| ID | 対象 | 目的 | 入力 |
| --- | --- | --- | --- |
| TC-b95d01e6 | Invoke-WUNativeCommand | プロセスの引数をそのまま渡し、取り込んだ出力を返す | Value=&#39;&#39;<br>Value=two words<br>Value=say&quot;hello<br>Value=C:\\folder\\<br>Value=C:\\path with spaces\\<br>Value=two	words |
| TC-915415c0 | Invoke-WUNativeCommand | バッチの引数を、cmd.exeを通してそのまま渡す | Value=&#39;&#39;<br>Value=two words<br>Value=a&amp;b<br>Value=a&#124;b<br>Value=a&gt;b<br>Value=a(b)<br>Value=a^b<br>Value=C:\\folder<br>Value=C:\\path with spaces |
| TC-690fffdf | Invoke-WUNativeCommand | cmd.exeが解釈し直すバッチの引数を拒否する | Value=a%b<br>Value=a!b<br>Value=say&quot;hello<br>Value=x&quot; &amp; echo INJECTED &amp; rem &quot;<br>Value=C:\\folder\\<br>Value=C:\\path with spaces\\<br>Value=two	words |
| TC-61c785db | Invoke-WUNativeCommand | 引数なしでバッチファイルを実行する |  |
| TC-aa55dac8 | Invoke-WUNativeCommand | 引数付きで.batファイルを実行する |  |
| TC-80ca424f | Invoke-WUNativeCommand | PATHで見つけたバッチコマンドを、異なる引数の値で実行する |  |
| TC-444789d5 | Invoke-WUNativeCommand | エラーを無視したときは、失敗の結果を返す |  |
| TC-c811b987 | Invoke-WUNativeCommand | エラー処理を続行するときは、構造化したエラーを書き込む |  |
| TC-dab0093d | Invoke-WUNativeCommand | 呼び出し元が終了するエラーを要求したときは、失敗で止まる |  |
| TC-94532600 | Invoke-WUNativeCommand | 失敗したバッチコマンドを、その終了コードと共に報告する |  |
| TC-c4f6eabd | Invoke-WUNativeCommand | 実際の終了コードを変えずに、選んだ終了コードを成功として扱う |  |
| TC-8ff7f2b3 | Invoke-WUNativeCommand | 要求しない限り出力を取り込まない |  |
| TC-779c92c7 | Invoke-WUNativeCommand | 実行の直前に、コマンドと引数でShouldProcessを評価する |  |

#### [NewAndroidEmulator.Tests.ps1](../../tests/integration/NewAndroidEmulator.Tests.ps1)

| ID | 対象 | 目的 | 入力 |
| --- | --- | --- | --- |
| TC-6c44662b | Android SDKとAVDの統合 | 選んだイメージと、インストール済みの最新のPixelのプロファイルで、実際のAVDを作る |  |
| TC-bd7d3e83 | Android SDKとAVDの統合 | 既存の構成を上書きせずに、重複した名前を拒否する |  |
| TC-e31cf01f | Android SDKとAVDの統合 | 実際のAVDを削除し、WhatIfでは残す |  |
| TC-698daeaf | Android SDKとAVDの統合 | WhatIfでは、分離したAVDのホームを変えない |  |

#### [NotoSansJp.NetworkIntegration.Tests.ps1](../../tests/integration/NotoSansJp.NetworkIntegration.Tests.ps1)

| ID | 対象 | 目的 | 入力 |
| --- | --- | --- | --- |
| TC-6b3f13ff | Noto Sans JPの発行元からのダウンロード | 固定した公開フォントを検証し、保存する |  |

#### [PSScriptFile.Tests.ps1](../../tests/integration/PSScriptFile.Tests.ps1)

| ID | 対象 | 目的 | 入力 |
| --- | --- | --- | --- |
| TC-45e2e67d | PowerShellのスクリプトファイルの動作 | スクリプトファイルを解析する |  |
| TC-0c81a178 | PowerShellのスクリプトファイルの動作 | ワイルドカードのPathの値を展開する |  |
| TC-45b80c88 | PowerShellのスクリプトファイルの動作 | LiteralPathをワイルドカードとして解釈せずに解析する |  |
| TC-cdb9de4c | PowerShellのスクリプトファイルの動作 | 有効なスクリプトファイルのLiteralPathを受け付ける |  |

#### [PathEnvironmentVariable.Machine.Tests.ps1](../../tests/integration/PathEnvironmentVariable.Machine.Tests.ps1)

| ID | 対象 | 目的 | 入力 |
| --- | --- | --- | --- |
| TC-073e1bad | コンピューターのPATHの統合 | 既存の項目を変えずにパスを追加する |  |
| TC-d1d9c7a8 | コンピューターのPATHの統合 | 正規化すると重複する項目を追加しない |  |
| TC-a303b956 | コンピューターのPATHの統合 | 正規化した値でパスを削除する |  |

#### [PathEnvironmentVariable.Process.Tests.ps1](../../tests/integration/PathEnvironmentVariable.Process.Tests.ps1)

| ID | 対象 | 目的 | 入力 |
| --- | --- | --- | --- |
| TC-c4469b0a | プロセスのPATHの統合 | パイプラインのパスを順に先頭に追加し、正規化して一致する全ての項目を削除する |  |
| TC-63089c7f | プロセスのPATHの統合 | 綴りを比べる間も、環境変数のリテラルの参照を保つ |  |
| TC-3e316bfd | プロセスのPATHの統合 | PATHの値を変えずに、追加と削除をプレビューする |  |
| TC-7fa95246 | プロセスのPATHの統合 | 既存の項目を変えずにパスを追加する |  |
| TC-b03fbe45 | プロセスのPATHの統合 | 正規化すると重複する項目を追加しない |  |
| TC-3e2acf1a | プロセスのPATHの統合 | 正規化した値でパスを削除する |  |

#### [PathEnvironmentVariable.User.Tests.ps1](../../tests/integration/PathEnvironmentVariable.User.Tests.ps1)

| ID | 対象 | 目的 | 入力 |
| --- | --- | --- | --- |
| TC-3d7e616d | ユーザーのPATHの統合 | 既存の項目を変えずにパスを追加する |  |
| TC-99ec0273 | ユーザーのPATHの統合 | 正規化すると重複する項目を追加しない |  |
| TC-b12fa580 | ユーザーのPATHの統合 | 一方の項目が環境変数を使っていても、重複を追加しない |  |
| TC-a44aae74 | ユーザーのPATHの統合 | 正規化した値でパスを削除する |  |
| TC-ce894143 | ユーザーのPATHの統合 | プロセスにUSERPROFILEがないときに、&lt;Kind&gt;のユーザーのPATHを再読み込みする | Expand=$true, Kind=ExpandString<br>Expand=$false, Kind=String |
| TC-177ccaf9 | ユーザーのPATHの統合 | ユーザーのPATHを再読み込みするときに、プロセスだけの変数への未解決の参照を保つ |  |
| TC-2593ae05 | ユーザーのPATHの統合 | 永続的なユーザーのPATHの展開可能な参照を保つ |  |

#### [PathProperty.Tests.ps1](../../tests/integration/PathProperty.Tests.ps1)

| ID | 対象 | 目的 | 入力 |
| --- | --- | --- | --- |
| TC-27bbdd1d | ConvertTo-WUFullPath | 存在しなくてもよい相対パスを変換する |  |
| TC-43e5c10d | ConvertTo-WUFullPath | パイプラインから複数の入力を受け付ける |  |
| TC-4d704bd7 | ConvertTo-WUFullPath | Resolve-WUPathからのPathInfoのパイプライン入力を変換する |  |
| TC-e12bbd74 | ConvertTo-WUFullPath | ファイルシステム以外のプロバイダーのパスを拒否する |  |
| TC-684b7c7c | ConvertTo-WUFullPath | ファイルシステム以外のPathInfoのパイプライン入力を拒否する |  |
| TC-111de215 | Resolve-WUPath | Resolve-Pathのワイルドカードの動作を保つ |  |
| TC-08f0f4b7 | Resolve-WUPath | LiteralPathをワイルドカードとして解釈せずに解決する |  |
| TC-338fade4 | Resolve-WUPath | 相対パスの出力を保つ |  |
| TC-ed98453f | Resolve-WUPath | パイプラインからパスの値を受け付ける |  |
| TC-29835dd4 | Resolve-WUPath | DenyMultiplePathsが結果を1個受け取ったときは、パスを1個返す |  |
| TC-f0262c22 | Resolve-WUPath | DenyMultiplePathsを指定したときは、ワイルドカードの複数の結果を拒否する |  |
| TC-2e8b39af | Resolve-WUPath | DenyMultiplePathsを指定したときは、パイプラインの複数の結果を拒否する |  |
| TC-29f80faa | Resolve-WUPath | DenyMultiplePathsで結果がないときは、ItemNotFoundExceptionを報告する |  |
| TC-3e951365 | Resolve-WUPathFromParameterSet | 既定のPathのパラメーターセットの名前で、Pathを解決する |  |
| TC-19280309 | Resolve-WUPathFromParameterSet | 既定のLiteralPathのパラメーターセットの名前で、LiteralPathを解決する |  |
| TC-8aa015cb | Resolve-WUPathFromParameterSet | 複数の独自のパスのパラメーターセットの名前をサポートする |  |
| TC-97803a5a | Resolve-WUPathFromParameterSet | 現在のディレクトリからの相対パスを返す |  |
| TC-bcf36151 | Resolve-WUPathFromParameterSet | パスが1個必要なときは、一致する複数のパスを拒否する |  |
| TC-5997fc4a | Resolve-WUPathFromParameterSet | プロバイダーが受け付ける資格情報でパスを解決する |  |
| TC-59204dcd | Resolve-WUPathFromParameterSet | パスの値のない、選んだパラメーターセットを拒否する |  |
| TC-11dc9eb5 | Resolve-WUPathFromParameterSet | 両方のパスのパラメーターに対応するパラメーターセットを拒否する |  |
| TC-433d4107 | Resolve-WUPathFromParameterSet | サポートしないパラメーターセットの名前を拒否する |  |
| TC-ccbd544e | Test-WUPathProperty | 存在しないパスにはfalseを返す |  |
| TC-81fae676 | Test-WUPathProperty | 追加のプロパティを指定しないときは、存在するパスにtrueを返す |  |
| TC-e615e2bc | Test-WUPathProperty | ワイルドカードのPathに一致するごとに結果を1個返す |  |
| TC-b96594fa | Test-WUPathProperty | 一致しないワイルドカードのPathにはfalseを返す |  |
| TC-e824bf54 | Test-WUPathProperty | LiteralPathの値をワイルドカードとして解釈せずに確認する |  |
| TC-4a350be2 | Test-WUPathProperty | ファイルシステム以外のプロバイダーのパスを確認する |  |
| TC-3673b65f | Assert-WUPathProperty | 存在するパスには何も出力しない |  |
| TC-dd69c486 | Assert-WUPathProperty | 存在しないパスにはエラーを報告する |  |
| TC-d4a96aa6 | Assert-WUPathProperty | AllowNonExistingを指定すると、存在しないパスを許す |  |
| TC-bfdad0ad | Assert-WUPathProperty | ワイルドカードのPathの値を展開する |  |
| TC-0c53fa4a | Assert-WUPathProperty | AllowNonExistingを指定すると、一致しないワイルドカードのPathを許す |  |
| TC-ab9d289f | Assert-WUPathProperty | LiteralPathの値をワイルドカードとして解釈せずに確認する |  |
| TC-78672266 | Assert-WUPathProperty | ファイルシステム以外のプロバイダーのパスを確認する |  |

#### [PowerShellGalleryPackages.NetworkIntegration.Tests.ps1](../../tests/integration/PowerShellGalleryPackages.NetworkIntegration.Tests.ps1)

| ID | 対象 | 目的 | 入力 |
| --- | --- | --- | --- |
| TC-9cec3de7 | PowerShell Galleryのインストーラーパッケージ | PSGalleryに&lt;PackageName&gt;を公開している | PackageName=7Zip4Powershell<br>PackageName=PSScriptAnalyzer<br>PackageName=PSWindowsUpdate |

#### [RegistryProperty.Tests.ps1](../../tests/integration/RegistryProperty.Tests.ps1)

| ID | 対象 | 目的 | 入力 |
| --- | --- | --- | --- |
| TC-635aee60 | レジストリのプロパティのコマンド | 32ビットの範囲を超える64ビットの整数を往復させる |  |
| TC-6267b6db | レジストリのプロパティのコマンド | ExpandStringの値の、展開していない環境変数の参照を保つ |  |
| TC-f6ebcdb7 | レジストリのプロパティのコマンド | 繰り返し書き込み、更新しても、型付きの配列の値を保つ | テストの実行時に決まる |
| TC-8537d8a9 | レジストリのプロパティのコマンド | レジストリのプロパティを型付きで作り、取得する |  |
| TC-668fe851 | レジストリのプロパティのコマンド | レジストリのプロパティの値と型を更新する |  |
| TC-fb2976da | レジストリのプロパティのコマンド | レジストリの既定値を設定、取得及び削除する |  |
| TC-6d73a817 | レジストリのプロパティのコマンド | MultiStringの値を保つ |  |
| TC-cc02cc50 | レジストリのプロパティのコマンド | レジストリのプロパティを削除し、そのキーを残す |  |
| TC-bc82a16b | レジストリのプロパティのコマンド | WhatIfではレジストリキーを作らない |  |
| TC-5a44f87e | レジストリのプロパティのコマンド | WhatIfでは、レジストリのプロパティを削除しない |  |
| TC-25f5de8a | レジストリのプロパティのコマンド | ないキー又はプロパティに対しては何もしない |  |

#### [RegistrySettingCommands.Tests.ps1](../../tests/integration/RegistrySettingCommands.Tests.ps1)

| ID | 対象 | 目的 | 入力 |
| --- | --- | --- | --- |
| TC-09993a1d | Windowsの設定コマンドの状態遷移 | &lt;Setting&gt;のサポートする全てのモードを設定する | Command=Set-WUAdvertisingIdMode, Options=@(Disabled, Default), Parameter=Mode, Setting=AdvertisingId<br>Command=Set-WUWindowsUpdateNotificationLevel, Options=@(None, RestartWarningsOnly, Default), Parameter=Level, Setting=WindowsUpdateNotificationLevel |
| TC-bbff2884 | Windowsの設定コマンドの状態遷移 | 公開コマンドで&lt;Setting&gt;を有効化、無効化及びプレビューする | 18件のデータ |
| TC-3f2ba3c0 | Set-WUWindowsUpdateNotificationLevelのポリシーの値 | &lt;Level&gt;のポリシーの値を書き込む | Expected=@(SetUpdateNotificationLevel=DWord:1, UpdateNotificationLevel=DWord:1), Level=RestartWarningsOnly<br>Expected=@(SetUpdateNotificationLevel=DWord:1, UpdateNotificationLevel=DWord:2), Level=None<br>Expected=@(SetUpdateNotificationLevel=absent, UpdateNotificationLevel=absent), Level=Default |

#### [Remove-WUEnvironmentVariable.Tests.ps1](../../tests/integration/Remove-WUEnvironmentVariable.Tests.ps1)

| ID | 対象 | 目的 | 入力 |
| --- | --- | --- | --- |
| TC-81e42c8f | Remove-WUEnvironmentVariable | &lt;InputKind&gt;で渡した全ての名前を削除する | InputKind=array<br>InputKind=pipeline<br>InputKind=property pipeline |
| TC-3eae49ff | Remove-WUEnvironmentVariable | 値を削除せずに、全ての名前の削除をプレビューする |  |
| TC-56430610 | Remove-WUEnvironmentVariable | 空のパイプラインを受け付け、値を削除しない |  |

#### [RuntimeCertificateSettings.Tests.ps1](../../tests/integration/RuntimeCertificateSettings.Tests.ps1)

| ID | 対象 | 目的 | 入力 |
| --- | --- | --- | --- |
| TC-d2ec3332 | 実行時の証明書の環境の統合 | 角括弧を解釈せずに、証明書のリテラルのパスを設定する |  |
| TC-851348d2 | 実行時の証明書の環境の統合 | ワイルドカードを1個の証明書に解決する |  |
| TC-937149d8 | 実行時の証明書の環境の統合 | 曖昧な証明書のパスを拒否し、環境を保つ |  |
| TC-b7ba72af | 実行時の証明書の環境の統合 | 存在しない証明書を拒否し、環境を保つ |  |
| TC-4c073c7b | 実行時の証明書の環境の統合 | 証明書としてのディレクトリを拒否し、環境を保つ |  |
| TC-3af2d095 | 実行時の証明書の環境の統合 | 値を変えずに、証明書と信頼ストアの設定をプレビューする |  |

#### [Set-WUEnvironmentVariable.Tests.ps1](../../tests/integration/Set-WUEnvironmentVariable.Tests.ps1)

| ID | 対象 | 目的 | 入力 |
| --- | --- | --- | --- |
| TC-018601f1 | Set-WUEnvironmentVariable | 名前を指定した変数を選んだスコープに設定する |  |
| TC-5a2c10ef | Set-WUEnvironmentVariable | 名前を指定した変数を複数のスコープに設定する |  |
| TC-7efbe2f7 | Set-WUEnvironmentVariable | WhatIfでは変数を設定しない |  |
| TC-2d85a8cc | Set-WUEnvironmentVariable | 値がnullのときは変数を削除する |  |
| TC-9f66254f | Set-WUEnvironmentVariable | PassThruのときだけ、保存した状態を返す |  |
| TC-7a5b8dbe | Set-WUEnvironmentVariable | PassThruなしでは、保存した状態を返さない |  |
| TC-d471c8a6 | Set-WUEnvironmentVariable | 無効な環境変数の名前を拒否する |  |
| TC-416cb16d | Set-WUEnvironmentVariable | 文字列でない環境変数の値を拒否する |  |

#### [SshKey.Tests.ps1](../../tests/integration/SshKey.Tests.ps1)

| ID | 対象 | 目的 | 入力 |
| --- | --- | --- | --- |
| TC-cf4162bd | SSHキーの統合 | パスフレーズを変え、誤ったパスフレーズの後もキーを保つ |  |
| TC-60940a8d | SSHキーの統合 | 重複の作成とForceのWhatIfでは、既存のキーを残す |  |
| TC-33b2a581 | SSHキーの統合 | 秘密鍵と公開鍵を作る |  |
| TC-200eba6f | SSHキーの統合 | キーのコメントを変える |  |

#### [StartupEntry.Tests.ps1](../../tests/integration/StartupEntry.Tests.ps1)

| ID | 対象 | 目的 | 入力 |
| --- | --- | --- | --- |
| TC-8f59eaf5 | スタートアップ項目のコマンド | 260文字のコマンドラインを受け付け、261文字は項目を置き換えずに拒否する |  |
| TC-87f66684 | スタートアップ項目のコマンド | 登録解除のときに、引数の引用符を保ち、WhatIfに従う |  |
| TC-88fbb981 | スタートアップ項目のコマンド | ユーザーのスタートアップ項目を登録、取得及び登録解除する |  |
| TC-2a44bfee | スタートアップ項目のコマンド | WhatIfでは、ユーザーのスタートアップ項目を登録しない |  |
| TC-e00d8646 | スタートアップ項目のコマンド | スタートアップの実行ファイルのパスとしてのディレクトリを拒否する |  |
| TC-d32a31ff | スタートアップ項目のコマンド | コンピューターのスタートアップ項目を登録し、登録解除する |  |

#### [TcpPort.Tests.ps1](../../tests/integration/TcpPort.Tests.ps1)

| ID | 対象 | 目的 | 入力 |
| --- | --- | --- | --- |
| TC-b08ef773 | ローカルのTCPポートのバインドの統合 | 動的なポートの割り当てを要求するので、ポート0を拒否する |  |
| TC-b82e9d61 | ローカルのTCPポートのバインドの統合 | リスナーを解放した後は、そのポートにtrueを返す |  |
| TC-b3cbd660 | ローカルのTCPポートのバインドの統合 | 実際のリスナーが要求したポートを使っている間は、falseを返す |  |
| TC-662455d4 | ローカルのTCPポートのバインドの統合 | IPv6のループバックのエンドポイントを別に確認する |  |

#### [Update-WUProcessEnvironment.Tests.ps1](../../tests/integration/Update-WUProcessEnvironment.Tests.ps1)

| ID | 対象 | 目的 | 入力 |
| --- | --- | --- | --- |
| TC-c3b73a05 | プロセスの環境の更新の統合 | コンピューターの変数を現在のプロセスにコピーする |  |
| TC-bc4b1c8c | プロセスの環境の更新の統合 | コンピューターの変数の代わりに、ユーザーの変数を使う |  |
| TC-ed07db63 | プロセスの環境の更新の統合 | コンピューターとユーザーのPATHの値を順に結合する |  |
| TC-38d49ffd | プロセスの環境の更新の統合 | WhatIfでは現在のプロセスを更新しない |  |

#### [UsbDiskImageVirtualDisk.Tests.ps1](../../tests/integration/UsbDiskImageVirtualDisk.Tests.ps1)

| ID | 対象 | 目的 | 入力 |
| --- | --- | --- | --- |
| TC-be26b3ed | 使い捨ての仮想ディスクへのrawイメージの書き込み | セクター単位で書き込み、イメージより後のバイト列を保つ |  |

#### [UserFontResource.Tests.ps1](../../tests/integration/UserFontResource.Tests.ps1)

| ID | 対象 | 目的 | 入力 |
| --- | --- | --- | --- |
| TC-712cd0fe | ユーザーのフォントリソース | フォントファイルをWindowsのセッションに読み込み、解放する |  |

#### [Waifu2xExtensionGui.NetworkIntegration.Tests.ps1](../../tests/integration/Waifu2xExtensionGui.NetworkIntegration.Tests.ps1)

| ID | 対象 | 目的 | 入力 |
| --- | --- | --- | --- |
| TC-f5d9d958 | Waifu2x-Extension-GUIの発行元のリリース | ダイジェストのある、公開済みのWindowsの完全なアーカイブを選ぶ |  |

#### [Waifu2xExtensionGuiArchive.Tests.ps1](../../tests/integration/Waifu2xExtensionGuiArchive.Tests.ps1)

| ID | 対象 | 目的 | 入力 |
| --- | --- | --- | --- |
| TC-3fd0c126 | Waifu2x-Extension-GUIのポータブル版のアーカイブの展開 | 実際のネイティブコマンドでアーカイブを検証し、展開する |  |

#### [WinGetPackages.NetworkIntegration.Tests.ps1](../../tests/integration/WinGetPackages.NetworkIntegration.Tests.ps1)

| ID | 対象 | 目的 | 入力 |
| --- | --- | --- | --- |
| TC-6d148f07 | WinGetのコミュニティカタログ | &lt;PackageId&gt;の完全一致を公開している | テストの実行時に決まる |

#### [Windows11Settings.Tests.ps1](../../tests/integration/Windows11Settings.Tests.ps1)

| ID | 対象 | 目的 | 入力 |
| --- | --- | --- | --- |
| TC-72336ad2 | Windows 11のユーザー設定のレジストリの変更 | デバイスのセットアップの提案の両方の状態を書き込む |  |
| TC-6f5735fa | Windows 11のユーザー設定のレジストリの変更 | タスクバーの両方の配置を書き込む |  |
| TC-8a69a099 | Windows 11のユーザー設定のレジストリの変更 | タスクバーの全ての検索のモードを書き込む |  |
| TC-5a13fbe1 | Windows 11のユーザー設定のレジストリの変更 | 従来のコンテキストメニューの既定値を設定し、削除する |  |
| TC-e809d19f | Windows 11のユーザー設定のレジストリの変更 | 日本語IMEの全ての半角の値を書き込む |  |
| TC-c89eb264 | Windows 11のユーザー設定のレジストリの変更 | &lt;Command&gt;をWhatIfで実行したときは、レジストリの値を変えない | Command=Enable-WUDeviceSetupSuggestions, Parameters=Hashtable<br>Command=Disable-WUDeviceSetupSuggestions, Parameters=Hashtable<br>Command=Set-WUTaskbarAlignment, Parameters=Hashtable<br>Command=Set-WUTaskbarAlignment, Parameters=Hashtable<br>Command=Set-WUTaskbarSearchMode, Parameters=Hashtable<br>Command=Set-WUTaskbarSearchMode, Parameters=Hashtable<br>Command=Enable-WUClassicContextMenu, Parameters=Hashtable<br>Command=Disable-WUClassicContextMenu, Parameters=Hashtable<br>Command=Set-WUJapaneseImeHalfWidthInput, Parameters=Hashtable |
| TC-097fc2ad | 日本語キーボードレイアウトのデバイスの動作 | 米国と日本のキーボードの値を書き込み、戻す |  |

#### [WindowsAutoLogon.Tests.ps1](../../tests/integration/WindowsAutoLogon.Tests.ps1)

| ID | 対象 | 目的 | 入力 |
| --- | --- | --- | --- |
| TC-bc17b5c7 | Windowsの自動サインインのコマンド | パスワードを見せずに、自動サインインの状態を取得する |  |
| TC-11ebafe1 | Windowsの自動サインインのコマンド | 専用のテスト環境で、自動サインインのデータを設定し、削除する |  |

### tidy

#### [CommandHelp.Tests.ps1](../../tests/tidy/CommandHelp.Tests.ps1)

| ID | 対象 | 目的 | 入力 |
| --- | --- | --- | --- |
| TC-df4a132d | コマンドヘルプのソース | エクスポートしたコマンド、そのパラメーター及び生成したコマンドの表と一致する |  |
| TC-7c2fc9f6 | ビルドした&lt;Culture&gt;のコマンドヘルプ | 全てのエクスポートした関数について揃っている |  |
| TC-2bdfdb24 | ビルドした日本語のコマンドヘルプ | 全てのエクスポートした関数について、ja-JPのヘルプファイルから読む |  |
| TC-ba7450d7 | ビルドした日本語のコマンドヘルプ | 別のカルチャーでは英語を使う |  |
| TC-77df727e | &lt;_&gt;の日本語のヘルプ | どちらの言語にもプレースホルダーがない |  |
| TC-ad2dad94 | &lt;_&gt;の日本語のヘルプ | 概要、説明、パラメーター及び例を翻訳している |  |
| TC-c271fa21 | &lt;_&gt;の日本語のヘルプ | 英語のヘルプの入力、出力及び注記の構造を保つ |  |

#### [Distribution.Tests.ps1](../../tests/tidy/Distribution.Tests.ps1)

| ID | 対象 | 目的 | 入力 |
| --- | --- | --- | --- |
| TC-e5715721 | 配布物の内容 | モジュールのエントリーのファイルを含む |  |
| TC-8946cb00 | 配布物の内容 | ModuleBuilderがコピーしたレジストリの構成データを含む |  |
| TC-fc5bd818 | 配布物の内容 | 開発用のコマンドでインポートできる |  |

#### [Documentation.Tests.ps1](../../tests/tidy/Documentation.Tests.ps1)

| ID | 対象 | 目的 | 入力 |
| --- | --- | --- | --- |
| TC-1728f467 | 英語の文書&lt;Path&gt; | 日本語版がある |  |
| TC-44ba33d2 | 日本語の文書&lt;Path&gt; | 英語版がある |  |
| TC-75acfa12 | 英語の文書&lt;Path&gt;の言語の行 | 日本語版にリンクする |  |
| TC-3d6c61da | 日本語の文書&lt;Path&gt;の言語の行 | 英語版にリンクする |  |
| TC-aae562ae | &lt;Path&gt;の相対リンク | 既存のファイルを指す |  |

#### [ModuleManifest.Tests.ps1](../../tests/tidy/ModuleManifest.Tests.ps1)

| ID | 対象 | 目的 | 入力 |
| --- | --- | --- | --- |
| TC-93d649b8 | ビルドしたモジュールマニフェスト | 有効である |  |
| TC-129333ec | ビルドしたモジュールマニフェスト | 元のリリースのバージョンを保つ |  |
| TC-9274f354 | ビルドしたモジュールマニフェスト | Windows PowerShell 5.1のDesktopを対象にする |  |
| TC-a755e310 | ビルドしたモジュールマニフェスト | 実行時のモジュールの依存関係がない |  |
| TC-c43b7278 | ビルドしたモジュールマニフェスト | コンテンツコマンドのオーバーライドを、Windows PowerShellだけに置く |  |
| TC-10677d4f | ビルドしたモジュールマニフェスト | コマンドのオーバーライドの制御を、Windows PowerShellだけでエクスポートする |  |
| TC-7389acae | ビルドしたモジュールマニフェスト | Invoke-WebRequestをPowerShellのコマンドのままにする |  |
| TC-235af5e2 | ビルドしたモジュールマニフェスト | スコープを持つ全ての公開コマンドで複数のScopeの値を受け付ける |  |
| TC-5fcfd7f7 | ビルドしたモジュールマニフェスト | ファイルを選ぶパラメーターに、一貫したワイルドカードとリテラルのパラメーターを使う |  |

#### [NativeAssembly.Tests.ps1](../../tests/tidy/NativeAssembly.Tests.ps1)

| ID | 対象 | 目的 | 入力 |
| --- | --- | --- | --- |
| TC-60a1b51e | C#のソースの配置 | 型の定義をPowerShellのソースに置かない |  |
| TC-8b994337 | C#のソースの配置 | プロジェクトファイルから全てのC#の型をビルドする |  |
| TC-6cfeaf7a | ネイティブアセンブリの配布 | ネイティブアセンブリをモジュールに含めて配布する |  |
| TC-6bf3cff1 | ネイティブアセンブリの配布 | ビルドしたマニフェストを通してネイティブアセンブリを読み込む |  |
| TC-823bf990 | ネイティブアセンブリの配布 | モジュールのインポート後に、相互運用の型を公開する |  |
| TC-8de0c0c1 | ネイティブアセンブリの配布 | モジュールのディレクトリからネイティブアセンブリを読み込む |  |
| TC-55dacd1f | ネイティブアセンブリの依存関係 | ネイティブアセンブリが参照する全てのアセンブリを解決する |  |
| TC-17909465 | モジュールの配布物の内容 | テストのアセンブリ、テストのスクリプト及びデバッグシンボルを含まない |  |
| TC-fdb120a2 | HTTPのフェイクサーバーのアセンブリ | モジュールの外のWindows PowerShell向けにビルドする |  |

### ツールのテスト

#### [CommandHelp.Tests.ps1](../../tests/tools/CommandHelp.Tests.ps1)

| ID | 対象 | 目的 | 入力 |
| --- | --- | --- | --- |
| TC-333a7da7 | コマンドリファレンスの生成 | 表の行だけを、エスケープした概要と共に序数の順で置き換える |  |
| TC-83cc675c | コマンドリファレンスの生成 | ja-JPのカルチャーに日本語のヘルプファイルを関連付ける |  |
| TC-ae7feba9 | コマンドリファレンスの生成 | ヘルプファイルのないコマンドを拒否する |  |
| TC-66566b89 | コマンドリファレンスの生成 | 概要のないヘルプファイルを拒否する |  |
| TC-5525b245 | コマンドリファレンスの生成 | コマンドの表がちょうど1個でない文書を拒否する | Template=# Reference<br><br>Template=&#124; --- &#124; --- &#124;<br><br>&#124; --- &#124; --- &#124;<br> |
| TC-2eeb409e | コマンドリファレンスの生成 | BOMのないUTF-8で書き込み、確認の間は一致するファイルを残す |  |
| TC-8da858e6 | コマンドリファレンスの生成 | ファイルを書き換えずに、古い表とバイト列の違いを拒否する | Difference=Rows<br>Difference=CRLF<br>Difference=BOM |
| TC-6e94d4f3 | コマンドヘルプのファイル | 英語と日本語のファイルを分け、序数の順に並べる |  |
| TC-ccc25cd1 | コマンドヘルプのファイル | &lt;Culture&gt;のカルチャーのPlatyPSの出力を正規化する | Culture=en-US<br>Culture=ja-JP |
| TC-8c89eea5 | コマンドヘルプのファイル | 全てのヘルプのカルチャーの固定の文章を定める |  |
| TC-6d98e778 | コマンドヘルプのファイル | 例のコードと注釈をそれぞれの要素に移し、URIのないリンクを削除する |  |
| TC-eb85a537 | コマンドヘルプのファイル | コードブロックがちょうど1個でない例を拒否する |  |
| TC-79c51b97 | コマンドヘルプの保守 | 新しいコマンドには、プレースホルダーを入れた英語と日本語のヘルプを作る |  |
| TC-d4f56608 | コマンドヘルプの保守 | 書いた文章を残し、コマンドからパラメーターを更新する |  |
| TC-a14b67ea | コマンドヘルプの保守 | エクスポートしていないコマンドのヘルプを報告し、削除する |  |

#### [ReleaseIdentity.Tests.ps1](../../tests/tools/ReleaseIdentity.Tests.ps1)

| ID | 対象 | 目的 | 入力 |
| --- | --- | --- | --- |
| TC-456eba8f | Get-ReleaseIdentity | リリースブランチからバージョンとタグを解決する |  |
| TC-9a15ec57 | Get-ReleaseIdentity | 同じリリースに既にあるタグを受け付ける |  |
| TC-c0b232c2 | Get-ReleaseIdentity | 空のタグの一覧を受け付ける |  |
| TC-bf3efb4a | Get-ReleaseIdentity | サポートするリリースのタグでないタグを無視する |  |
| TC-bd26580f | Get-ReleaseIdentity | リリースブランチでないブランチを拒否する | Branch=master<br>Branch=release/1.2<br>Branch=release/1.2.3.4<br>Branch=release/01.2.3<br>Branch=release/1.2.3-preview.1<br>Branch=release/1.2.3-preview-1<br>Branch=feature/release/1.2.3 |
| TC-b3432fe3 | Get-ReleaseIdentity | マニフェストのバージョンと一致しないブランチのバージョンを拒否する |  |
| TC-09b60ff2 | Get-ReleaseIdentity | 既存のリリースのタグより古いバージョンを拒否する |  |
| TC-28f7c562 | Get-ReleaseIdentity | 安定版を、そのプレビュー版より新しいものとして扱う |  |
| TC-e8991ff8 | Get-ReleaseIdentity | 既存のプレビュー版より古いプレビュー版を拒否する |  |

#### [ReleasePublicationState.Tests.ps1](../../tests/tools/ReleasePublicationState.Tests.ps1)

| ID | 対象 | 目的 | 入力 |
| --- | --- | --- | --- |
| TC-a00587e5 | Get-ReleasePublicationState | まだ何もないときは、未公開のリリースを報告する |  |
| TC-797f87c3 | Get-ReleasePublicationState | 既にリリースのコミットを指すタグを報告する |  |
| TC-92b1389c | Get-ReleasePublicationState | 完了したリリースを報告し、再実行では全ての公開を飛ばす |  |
| TC-de168cd8 | Get-ReleasePublicationState | 別のコミットを指すタグを拒否する |  |
| TC-a0123e04 | Get-ReleasePublicationState | タグのない公開済みのGalleryのバージョンを拒否する |  |
| TC-f08a1c6f | Get-ReleasePublicationState | タグより前に公開したGitHub Releaseを拒否する |  |
| TC-cbf359bb | Get-ReleasePublicationState | Galleryのバージョンより前に公開したGitHub Releaseを拒否する |  |

#### [ReleaseVersion.Tests.ps1](../../tests/tools/ReleaseVersion.Tests.ps1)

| ID | 対象 | 目的 | 入力 |
| --- | --- | --- | --- |
| TC-3ce9a4f7 | Set-ReleaseVersion | プレビュー版では、ModuleVersionとPrereleaseを更新する |  |
| TC-59114b4f | Set-ReleaseVersion | 同じ基のバージョンの安定版ではPrereleaseを消す |  |
| TC-3bdde66b | Set-ReleaseVersion | 現在のバージョンより大きくないバージョンを拒否する |  |
| TC-471f9dec | Set-ReleaseVersion | 現在のバージョンより低いバージョンを拒否する |  |
| TC-c623823b | Set-ReleaseVersion | サポートしないリリースのバージョンを拒否する | Version=2.1<br>Version=2.1.0-preview.1<br>Version=2.1.0-preview+1<br>Version=2.1.0-preview-1 |
| TC-4410c7e1 | Set-ReleaseVersion | WhatIfではマニフェストを更新しない |  |

#### [ReleaseWorkflow.Tests.ps1](../../tests/tools/ReleaseWorkflow.Tests.ps1)

| ID | 対象 | 目的 | 入力 |
| --- | --- | --- | --- |
| TC-ec14cee5 | リリースの公開の照会 | 存在するGalleryのバージョンを報告する |  |
| TC-22ff1704 | リリースの公開の照会 | Galleryの完全一致の照会にプレリリースのパッケージを含める |  |
| TC-d748877f | リリースの公開の照会 | Galleryのパッケージが見つからないエラーだけを未公開として受け付ける |  |
| TC-fec8c746 | リリースの公開の照会 | 見つからないに分類されたGalleryの失敗も伝える | ErrorId=HttpRequestFailed, Message=Connection failed.<br>ErrorId=ResourceNotFound, Message=Repository endpoint returned HTTP 404.<br>ErrorId=FindVersionConvertToPSResourceFailure, Message=Invalid Gallery response. |
| TC-8f6816dc | リリースの公開の照会 | 完全な照会が成功した後に、GitHubのリリースがないことを報告する |  |
| TC-04639c7e | リリースの公開の照会 | 最初のページより後のGitHubのリリースを見つける |  |
| TC-5174fa04 | リリースの公開の照会 | 一致するGitHubのプレリリースを見つける |  |
| TC-ec317227 | リリースの公開の照会 | 誤ったGitHubのプレリリースの状態を拒否する |  |
| TC-9c92d93e | リリースの公開の照会 | 公開していないGitHubの下書きを拒否する |  |
| TC-7716870f | リリースの公開の照会 | GitHubの認証とAPIの失敗を伝える |  |
| TC-bff679ae | リリースの公開の照会 | 不正な形式のGitHubの応答を拒否する |  |
| TC-6cf13061 | リリースの公開の照会 | 再開できる公開を認識するのに、リモートの注釈付きタグのコミットを使う |  |
| TC-08439ea4 | リリースの公開の照会 | ローカルだけのタグを、公開したリモートのタグとして扱わない |  |
| TC-ed2e6b55 | リリースの公開の照会 | Galleryとにまたがって、GitHubのプレリリースを照会する |  |
| TC-9e596bac | リリースの公開の照会 | Galleryにないバージョンが現れるのを待つ |  |
| TC-7fa6d633 | リリースの公開の照会 | Galleryを照会できないときは、公開の待機を止める |  |
| TC-69e06257 | リリースの公開の照会 | Galleryへの最後の照会に失敗した後は待機しない |  |
| TC-501ed609 | Invoke-ReleasePublish | キーを必要とせず、成果物を変えずに、WhatIfに従う |  |
| TC-7eda9566 | Invoke-ReleasePublish | アーカイブ又はタグを作る前に資格情報を確認する |  |
| TC-297d55d9 | Invoke-ReleasePublish | 順に公開し、構造化した結果を1個だけ返す |  |
| TC-4db6b71e | Invoke-ReleasePublish | Galleryとで一致するGitHubのメタデータで、プレリリースを公開する |  |
| TC-a4c9e49c | Invoke-ReleasePublish | pushに失敗した後は、一致するローカルのタグを再利用する |  |
| TC-675de454 | Invoke-ReleasePublish | WhatIfでも、別のコミットのローカルのタグを拒否する |  |
| TC-27d01690 | Invoke-ReleasePublish | タグのpushに失敗した後は、Galleryに公開しない |  |
| TC-ea706c59 | Invoke-ReleasePublish | Galleryで確認する前にGitHub Releaseを作らない |  |
| TC-babfbfab | Invoke-ReleasePublish | Galleryへの公開の後から、資格情報なしで、重複して公開せずに再開する |  |
| TC-a342cc04 | Invoke-ReleasePublish | 完了した公開を飛ばし、構成証明の成果物を返さない |  |
| TC-4318e671 | Invoke-ReleasePublish | WhatIfでも、別のバージョンでビルドした成果物を拒否する |  |
| TC-32f9f04d | リリースのチェックアウトの検証 | コミットしたマニフェストのバージョンを使い、origin/masterを明示的に更新する |  |
| TC-b5ef70ef | リリースのチェックアウトの検証 | 公開のバージョンに、コミットしたプレリリースのラベルを使う |  |
| TC-c4600153 | リリースのチェックアウトの検証 | 別のコミットのチェックアウトを拒否する |  |
| TC-0979cdf8 | リリースのチェックアウトの検証 | 存在しないコミットオブジェクトを拒否する |  |
| TC-2bc6f6a1 | リリースのチェックアウトの検証 | origin/masterの外のコミットを拒否する |  |
| TC-0b025acc | リリースのチェックアウトの検証 | 変更した又は追跡していないソースファイルを拒否する | GitCommand=status<br>GitCommand=ls-files |
| TC-b8ba8122 | リリースのチェックアウトの検証 | コミットしたマニフェストと異なるブランチのバージョンを拒否する |  |
| TC-e7c4452a | リリースのチェックアウトの検証 | 状態の確認に失敗したときは公開しない |  |
| TC-658d35d5 | コミットしたリリースマニフェスト | 要求したコミットからバージョンを読む |  |
| TC-35addab5 | コミットしたリリースマニフェスト | 要求したコミットからプレリリースのラベルを読む |  |
| TC-05be26ac | コミットしたリリースマニフェスト | バージョンのないマニフェストを拒否する |  |
| TC-e9ba12e3 | コミットしたリリースマニフェスト | 実行せずに、実行可能なマニフェストの内容を拒否する |  |
| TC-d9ffbf43 | コミットしたリリースマニフェスト | 2個以上のデータの表を拒否する |  |
| TC-3f40649e | Invoke-BumpのWhatIf | 書き込み、コミット、push及びプルリクエストの作成をしない |  |
| TC-bf6d3f2d | Invoke-BumpのWhatIf | WhatIfでも、バージョンの順序を検証する |  |
| TC-9575b9dd | Invoke-BumpのWhatIf | WhatIfで次のプレビュー版を受け付ける |  |

#### [ScriptAnalyzerRules.Tests.ps1](../../tests/tools/ScriptAnalyzerRules.Tests.ps1)

| ID | 対象 | 目的 | 入力 |
| --- | --- | --- | --- |
| TC-3352e164 | PSWinUtilのPSScriptAnalyzerのルール | 一致するコメントや文字列のない行の継続を警告する |  |
| TC-cf7e2cbd | PSWinUtilのPSScriptAnalyzerのルール | 制御構造の入れ子が3段を超えたときは警告する |  |
| TC-5f5300ea | PSWinUtilのPSScriptAnalyzerのルール | 入れ子の関数を別々に測る |  |
