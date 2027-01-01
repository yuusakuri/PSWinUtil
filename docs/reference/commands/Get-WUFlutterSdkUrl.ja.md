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

Windows用のFlutter SDKのダウンロードURLを取得する。

## SYNTAX

### __AllParameterSets

```
Get-WUFlutterSdkUrl [[-Version] <string>] [-Channel <string>] [-Architecture <string>]
 [<CommonParameters>]
```

## DESCRIPTION

Flutterの公式のリリースインデックスを読み取り、Windows用のFlutter SDKのリリースのダウンロードURLを返す。Versionを省略した場合は、選択したチャネル及びアーキテクチャの現在のリリースを返す。

## EXAMPLES

### 例1

```powershell
Get-WUFlutterSdkUrl -Version '3.47.1'
```

x64のコンピューターで、stableのx64用Flutter SDK 3.47.1のダウンロードURLを返す。

### 例2

```powershell
Get-WUFlutterSdkUrl -Channel 'beta' -Architecture 'x64'
```

betaのx64用Flutter SDKの現在のダウンロードURLを返す。

## PARAMETERS

### -Architecture

SDKのアーキテクチャとしてx64又はarm64を指定する。既定値は、現在のWindowsの環境から検出する。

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

リリースチャネルとしてstable又はbetaを指定する。既定値はstableである。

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

Flutter SDKのバージョンを指定する。省略した場合又は空の値を指定した場合は、要求したチャネルの現在のリリースを選択する。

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

このコマンドレットは、共通パラメーター-Debug、-ErrorAction、-ErrorVariable、-InformationAction、-InformationVariable、-OutBuffer、-OutVariable、-PipelineVariable、-ProgressAction、-Verbose、-WarningAction及び-WarningVariableをサポートする。詳細は、[about_CommonParameters](https://go.microsoft.com/fwlink/?LinkID=113216)に記載している。

## INPUTS

### System.String

## OUTPUTS

### System.String

## NOTES

## RELATED LINKS
