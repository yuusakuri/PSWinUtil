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

利用可能なAndroidのシステムイメージのパッケージを取得する。

## SYNTAX

### __AllParameterSets

```
Get-WUAndroidSystemImage [[-PlatformVersion] <int>] [[-SystemImageTag] <string>] [[-Abi] <string>]
 [<CommonParameters>]
```

## DESCRIPTION

選択したイメージのタグ、ABI及び省略可能なAPIレベルについて、Android SDKが報告する安定版のシステムイメージのパッケージを取得する。

## EXAMPLES

### 例1

```powershell
Get-WUAndroidSystemImage
```

Android SDKで利用可能な安定版のシステムイメージのパッケージを一覧表示する。

### 例2

```powershell
Get-WUAndroidSystemImage -PlatformVersion 35 -SystemImageTag google_apis -Abi x86_64
```

Android API 35用のx86_64のGoogle APIsの安定版のイメージを一覧表示する。

## PARAMETERS

### -Abi

システムイメージのCPU ABIを指定する。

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

含めるAndroidのAPIレベルを指定する。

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

google_apis、google_apis_playstore、defaultなどのイメージの種類を指定する。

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

このコマンドレットは、共通パラメーター-Debug、-ErrorAction、-ErrorVariable、-InformationAction、-InformationVariable、-OutBuffer、-OutVariable、-PipelineVariable、-ProgressAction、-Verbose、-WarningAction及び-WarningVariableをサポートする。詳細は、[about_CommonParameters](https://go.microsoft.com/fwlink/?LinkID=113216)に記載している。

## INPUTS

### None

## OUTPUTS

### PSWinUtil.AndroidSystemImage

## NOTES

## RELATED LINKS
