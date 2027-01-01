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

既定では利用可能な最新の Pixel を使って、Android 仮想デバイスを作成する。

## SYNTAX

### __AllParameterSets

```
New-WUAndroidEmulator [[-Name] <string>] [[-Device] <string>] [[-PlatformVersion] <int>]
 [[-SystemImageVersion] <string>] [[-SystemImageTag] <string>] [[-Abi] <string>] [-Force] [-WhatIf]
 [-Confirm] [<CommonParameters>]
```

## DESCRIPTION

Android CLI を使ってシステムイメージをインストールし、avdmanager を使って AVD を作成する。既定では、インストールされているツールが提供する標準の Pixel のプロファイルのうち番号が最も大きいもの、要求したイメージのタグ及び ABI で利用可能な安定版の最も大きい API、及びその最新のシステムイメージのパッケージのバージョンを選択する。Force を指定しない限り、既存の AVD は残す。PATH で Android CLI 及び avdmanager が利用できる必要がある。Java 及び Android SDK Command-Line Tools がインストールされている必要がある。エミュレーターは起動せず、インストールされている SDK のツールのバージョンも変更しない。

## EXAMPLES

### 例 1

```powershell
New-WUAndroidEmulator
```

利用可能な最新の標準の Pixel 及び安定版の Android API で AVD を作成する。

### 例 2

```powershell
New-WUAndroidEmulator -Name 'App_API_35' -Device 'pixel_8' -PlatformVersion 35 -SystemImageTag google_apis_playstore
```

Google Play を含む Android API 35 で動作する Pixel 8 の AVD を作成する。

### 例 3

```powershell
New-WUAndroidEmulator -PlatformVersion 29 -SystemImageTag default -SystemImageVersion '8.0.0'
```

Android API 29 及びその既定の x86_64 のシステムイメージのパッケージのバージョン 8.0.0 を使って、そのバージョンが利用可能な場合に AVD を作成する。

### 例 4

```powershell
New-WUAndroidEmulator -Name 'Preview' -PlatformVersion 35 -WhatIf
```

システムイメージのインストール及び AVD の作成をせずに、作成の内容をプレビューする。

## PARAMETERS

### -Abi

システムイメージの CPU ABI を指定する。既定値は x86_64 である。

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

avdmanager のデバイス ID を指定する。既定値は、最新の標準の Pixel のプロファイル（pixel_N）である。より新しいプロファイルを得るには、Command-Line Tools を更新する。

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

選択した名前の既存の AVD を avdmanager が置き換えることを許可する。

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

AVD の名前を指定する。既定値は、デバイス及び API を解決した後の DEVICE_API_VERSION である。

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

Android の API レベルを指定する。既定値は、選択したタグ及び ABI で利用可能な安定版の最も大きい API である。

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

google_apis、google_apis_playstore、default などのイメージの種類を指定する。既定値は google_apis である。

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

android sdk list --all --all-versions が報告する、三つの部分から成るシステムイメージのパッケージのバージョンを、API レベルとは別に指定する。既定値は、選択した API、タグ及び ABI で利用可能な最新のバージョンである。バージョンを明示的に指定すると、Android CLI が共有の SDK のイメージのパッケージをダウングレードすることがある。そのパッケージを使うほかの AVD も、選択したバージョンを使うことになる。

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

このコマンドレットは、共通パラメーター -Debug、-ErrorAction、-ErrorVariable、-InformationAction、-InformationVariable、-OutBuffer、-OutVariable、-PipelineVariable、-ProgressAction、-Verbose、-WarningAction 及び -WarningVariable をサポートする。詳細は、[about_CommonParameters](https://go.microsoft.com/fwlink/?LinkID=113216) に記載している。

## INPUTS

### None

## OUTPUTS

### System.Management.Automation.PSCustomObject

## NOTES

## RELATED LINKS
