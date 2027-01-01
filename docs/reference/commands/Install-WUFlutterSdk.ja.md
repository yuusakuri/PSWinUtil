---
document type: cmdlet
external help file: PSWinUtil-help.xml
HelpUri: ''
Locale: ja-JP
Module Name: PSWinUtil
ms.date: 01/01/2027
PlatyPS schema version: 2024-05-01
title: Install-WUFlutterSdk
---

# Install-WUFlutterSdk

## SYNOPSIS

Windows に Flutter SDK をインストールする。

## SYNTAX

### __AllParameterSets

```
Install-WUFlutterSdk [[-Version] <string>] [-Channel <string>] [-Architecture <string>]
 [-DestinationPath <string>] [-WhatIf] [-Confirm] [<CommonParameters>]
```

## DESCRIPTION

Windows 用の Flutter SDK の公式のアーカイブをダウンロードしてインストール先のディレクトリの下にインストールし、flutter\bin を現在のユーザーの PATH に追加してから、現在のプロセスの環境を更新する。このコマンドは、インストールした Flutter 及び Dart のコマンドを確認し、その後 Flutter doctor のレポートを表示する。このレポートは成功の条件には使わない。インストールに失敗した場合は、既存の Flutter のインストールを元に戻す。一時ファイルは、操作の後に削除する。

## EXAMPLES

### 例 1

```powershell
Install-WUFlutterSdk
```

現在の stable の Flutter SDK を USERPROFILE\flutter の下にインストールする。

### 例 2

```powershell
Install-WUFlutterSdk -Version '3.47.1' -DestinationPath 'C:\Development'
```

Flutter SDK 3.47.1 を C:\Development\flutter の下にインストールし、そのディレクトリを返す。

## PARAMETERS

### -Architecture

SDK のアーキテクチャとして x64 又は arm64 を指定する。既定値は、現在の Windows の環境から検出する。

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: Named
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -Channel

リリースチャネルとして stable 又は beta を指定する。既定値は stable である。

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: Named
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -Confirm

コマンドレットを実行する前に確認を求める。

```yaml
Type: System.Management.Automation.SwitchParameter
DefaultValue: ''
SupportsWildcards: false
Aliases:
- cf
ParameterSets:
- Name: (All)
  Position: Named
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -DestinationPath

インストールした flutter ディレクトリを格納するディレクトリを指定する。既定値は USERPROFILE で、Flutter は USERPROFILE\flutter の下にインストールする。

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: Named
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -Version

Flutter SDK のバージョンを指定する。省略した場合又は空の値を指定した場合は、要求したチャネルの現在のリリースを選択する。

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 0
  IsRequired: false
  ValueFromPipeline: true
  ValueFromPipelineByPropertyName: true
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -WhatIf

コマンドレットを実行した場合の動作を表示する。コマンドレットは実行しない。

```yaml
Type: System.Management.Automation.SwitchParameter
DefaultValue: ''
SupportsWildcards: false
Aliases:
- wi
ParameterSets:
- Name: (All)
  Position: Named
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### CommonParameters

このコマンドレットは、共通パラメーター -Debug、-ErrorAction、-ErrorVariable、-InformationAction、-InformationVariable、-OutBuffer、-OutVariable、-PipelineVariable、-ProgressAction、-Verbose、-WarningAction 及び -WarningVariable をサポートする。詳細は、[about_CommonParameters](https://go.microsoft.com/fwlink/?LinkID=113216) に記載している。

## INPUTS

### System.String

## OUTPUTS

### System.IO.DirectoryInfo

## NOTES

## RELATED LINKS
