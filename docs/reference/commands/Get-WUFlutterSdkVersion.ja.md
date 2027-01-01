---
document type: cmdlet
external help file: PSWinUtil-help.xml
HelpUri: ''
Locale: ja-JP
Module Name: PSWinUtil
ms.date: 01/01/2027
PlatyPS schema version: 2024-05-01
title: Get-WUFlutterSdkVersion
---

# Get-WUFlutterSdkVersion

## SYNOPSIS

Windows 用の Flutter SDK のバージョンを一覧表示する。

## SYNTAX

### __AllParameterSets

```
Get-WUFlutterSdkVersion [[-Channel] <string>] [[-Architecture] <string>] [-Latest]
 [<CommonParameters>]
```

## DESCRIPTION

Windows 用の Flutter SDK のバージョンを一覧表示する。

## EXAMPLES

### 例 1

```powershell
Get-WUFlutterSdkVersion
```

Windows 用の Flutter SDK のバージョンを一覧表示する。

## PARAMETERS

### -Architecture

SDK のアーキテクチャを選択する。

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

### -Channel

Flutter の stable 又は beta のチャネルを選択する。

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

### -Latest

コマンドに応じて、利用可能な最新の安定版又は現在のコミットを選択する。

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

### CommonParameters

このコマンドレットは、共通パラメーター -Debug、-ErrorAction、-ErrorVariable、-InformationAction、-InformationVariable、-OutBuffer、-OutVariable、-PipelineVariable、-ProgressAction、-Verbose、-WarningAction 及び -WarningVariable をサポートする。詳細は、[about_CommonParameters](https://go.microsoft.com/fwlink/?LinkID=113216) に記載している。

## INPUTS

## OUTPUTS

### System.String

## NOTES

## RELATED LINKS
