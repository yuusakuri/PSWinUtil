---
document type: cmdlet
external help file: PSWinUtil-help.xml
HelpUri: ''
Locale: ja-JP
Module Name: PSWinUtil
ms.date: 01/01/2027
PlatyPS schema version: 2024-05-01
title: Find-WUChromeProfile
---

# Find-WUChromeProfile

## SYNOPSIS

記録されているメールアドレスが一致する Chrome のプロファイルを探す。

## SYNTAX

### __AllParameterSets

```
Find-WUChromeProfile [-Email] <string> [[-UserDataPath] <string>] [<CommonParameters>]
```

## DESCRIPTION

記録されているメールアドレスが一致する Chrome のプロファイルを探す。

## EXAMPLES

### 例 1

```powershell
Find-WUChromeProfile -Email dev@example.com
```

記録されているメールアドレスが一致する Chrome のプロファイルを探す。

## PARAMETERS

### -Email

メールアドレスを指定する。

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 0
  IsRequired: true
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -UserDataPath

Chrome のユーザーデータのルートディレクトリを指定する。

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

## OUTPUTS

### System.IO.DirectoryInfo

## NOTES

## RELATED LINKS
