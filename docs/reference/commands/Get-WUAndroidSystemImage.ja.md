---
document type: cmdlet
external help file: PSWinUtil-help.xml
HelpUri: ''
Locale: ja-JP
Module Name: PSWinUtil
ms.date: 01/01/2027
PlatyPS schema version: 2024-05-01
title: Get-WUAndroidSystemImage
---

# Get-WUAndroidSystemImage

## SYNOPSIS

利用可能な Android のシステムイメージのパッケージを取得する。

## SYNTAX

### __AllParameterSets

```
Get-WUAndroidSystemImage [[-PlatformVersion] <int>] [[-SystemImageTag] <string>] [[-Abi] <string>]
 [<CommonParameters>]
```

## DESCRIPTION

選択したイメージのタグ、ABI 及び省略可能な API レベルについて、Android SDK が報告する安定版のシステムイメージのパッケージを取得する。

## EXAMPLES

### 例 1

```powershell
Get-WUAndroidSystemImage
```

Android SDK で利用可能な安定版のシステムイメージのパッケージを一覧表示する。

### 例 2

```powershell
Get-WUAndroidSystemImage -PlatformVersion 35 -SystemImageTag google_apis -Abi x86_64
```

Android API 35 用の x86_64 の Google APIs の安定版のイメージを一覧表示する。

## PARAMETERS

### -Abi

システムイメージの CPU ABI を指定する。

```yaml
Type: System.String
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

### -PlatformVersion

含める Android の API レベルを指定する。

```yaml
Type: System.Int32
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

### -SystemImageTag

google_apis、google_apis_playstore、default などのイメージの種類を指定する。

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

### CommonParameters

このコマンドレットは、共通パラメーター -Debug、-ErrorAction、-ErrorVariable、-InformationAction、-InformationVariable、-OutBuffer、-OutVariable、-PipelineVariable、-ProgressAction、-Verbose、-WarningAction 及び -WarningVariable をサポートする。詳細は、[about_CommonParameters](https://go.microsoft.com/fwlink/?LinkID=113216) に記載している。

## INPUTS

### None

## OUTPUTS

### PSWinUtil.AndroidSystemImage

## NOTES

## RELATED LINKS
