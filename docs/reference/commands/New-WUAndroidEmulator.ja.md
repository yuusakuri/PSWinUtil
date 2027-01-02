---
document type: cmdlet
external help file: PSWinUtil-help.xml
HelpUri: ''
Locale: ja-JP
Module Name: PSWinUtil
ms.date: 01/01/2027
PlatyPS schema version: 2024-05-01
title: New-WUAndroidEmulator
---

# New-WUAndroidEmulator

## SYNOPSIS

既定では利用可能な最新のPixelを使って、Android仮想デバイスを作成する。

## SYNTAX

### __AllParameterSets

```
New-WUAndroidEmulator [[-Name] <string>] [[-Device] <string>] [[-PlatformVersion] <int>]
 [[-SystemImageVersion] <string>] [[-SystemImageTag] <string>] [[-Abi] <string>] [-Force] [-WhatIf]
 [-Confirm] [<CommonParameters>]
```

## DESCRIPTION

Android CLIを使ってシステムイメージをインストールし、avdmanagerを使ってAVDを作成する。既定では、インストールされているツールが提供する標準のPixelのプロファイルのうち番号が最も大きいもの、要求したイメージのタグ及びABIで利用可能な安定版の最も大きいAPI、及びその最新のシステムイメージのパッケージのバージョンを選択する。Forceを指定しない限り、既存のAVDは残す。PATHでAndroid CLI及びavdmanagerが利用できる必要がある。Java及びAndroid SDK Command-Line Toolsがインストールされている必要がある。エミュレーターは起動せず、インストールされているSDKのツールのバージョンも変更しない。

## EXAMPLES

### 例1

```powershell
New-WUAndroidEmulator
```

利用可能な最新の標準のPixel及び安定版のAndroid APIでAVDを作成する。

### 例2

```powershell
New-WUAndroidEmulator -Name 'App_API_35' -Device 'pixel_8' -PlatformVersion 35 -SystemImageTag google_apis_playstore
```

Google Playを含むAndroid API 35で動作するPixel 8のAVDを作成する。

### 例3

```powershell
New-WUAndroidEmulator -PlatformVersion 29 -SystemImageTag default -SystemImageVersion '8.0.0'
```

Android API 29及びその既定のx86_64のシステムイメージのパッケージのバージョン8.0.0を使って、そのバージョンが利用可能な場合にAVDを作成する。

### 例4

```powershell
New-WUAndroidEmulator -Name 'Preview' -PlatformVersion 35 -WhatIf
```

システムイメージのインストール及びAVDの作成をせずに、作成の内容をプレビューする。

## PARAMETERS

### -Abi

システムイメージのCPU ABIを指定する。既定値はx86_64である。

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 5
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

### -Device

avdmanagerのデバイスIDを指定する。既定値は、最新の標準のPixelのプロファイル（pixel_N）である。より新しいプロファイルを得るには、Command-Line Toolsを更新する。

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 1
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -Force

選択した名前の既存のAVDをavdmanagerが置き換えることを許可する。

```yaml
Type: System.Management.Automation.SwitchParameter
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

### -Name

AVDの名前を指定する。既定値は、デバイス及びAPIを解決した後のDEVICE_API_VERSIONである。

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 0
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -PlatformVersion

AndroidのAPIレベルを指定する。既定値は、選択したタグ及びABIで利用可能な安定版の最も大きいAPIである。

```yaml
Type: System.Int32
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 2
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -SystemImageTag

google_apis、google_apis_playstore、defaultなどのイメージの種類を指定する。既定値はgoogle_apisである。

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 4
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -SystemImageVersion

android sdk list --all --all-versionsが報告する、三つの部分から成るシステムイメージのパッケージのバージョンを、APIレベルとは別に指定する。既定値は、選択したAPI、タグ及びABIで利用可能な最新のバージョンである。バージョンを明示的に指定すると、Android CLIが共有のSDKのイメージのパッケージをダウングレードすることがある。そのパッケージを使うほかのAVDも、選択したバージョンを使うことになる。

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 3
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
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

このコマンドレットは、共通パラメーター-Debug、-ErrorAction、-ErrorVariable、-InformationAction、-InformationVariable、-OutBuffer、-OutVariable、-PipelineVariable、-ProgressAction、-Verbose、-WarningAction及び-WarningVariableをサポートする。詳細は、[about_CommonParameters](https://go.microsoft.com/fwlink/?LinkID=113216)に記載している。

## INPUTS

### None

## OUTPUTS

### System.Management.Automation.PSCustomObject

## NOTES

## RELATED LINKS
