---
document type: cmdlet
external help file: PSWinUtil-help.xml
HelpUri: ''
Locale: ja-JP
Module Name: PSWinUtil
ms.date: 01/01/2027
PlatyPS schema version: 2024-05-01
title: Get-WUFlutterSdkUrl
---

# Get-WUFlutterSdkUrl

## SYNOPSIS

Windows 用の Flutter SDK のダウンロード URL を取得する。

## SYNTAX

### __AllParameterSets

```
Get-WUFlutterSdkUrl [[-Version] <string>] [-Channel <string>] [-Architecture <string>]
 [<CommonParameters>]
```

## DESCRIPTION

Flutter の公式のリリースインデックスを読み取り、Windows 用の Flutter SDK のリリースのダウンロード URL を返す。Version を省略した場合は、選択したチャネル及びアーキテクチャの現在のリリースを返す。

## EXAMPLES

### 例 1

```powershell
Get-WUFlutterSdkUrl -Version '3.47.1'
```

x64 のコンピューターで、stable の x64 用 Flutter SDK 3.47.1 のダウンロード URL を返す。

### 例 2

```powershell
Get-WUFlutterSdkUrl -Channel 'beta' -Architecture 'x64'
```

beta の x64 用 Flutter SDK の現在のダウンロード URL を返す。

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

### CommonParameters

このコマンドレットは、共通パラメーター -Debug、-ErrorAction、-ErrorVariable、-InformationAction、-InformationVariable、-OutBuffer、-OutVariable、-PipelineVariable、-ProgressAction、-Verbose、-WarningAction 及び -WarningVariable をサポートする。詳細は、[about_CommonParameters](https://go.microsoft.com/fwlink/?LinkID=113216) に記載している。

## INPUTS

### System.String

## OUTPUTS

### System.String

## NOTES

## RELATED LINKS
