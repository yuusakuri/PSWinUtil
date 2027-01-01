---
document type: cmdlet
external help file: PSWinUtil-help.xml
HelpUri: ''
Locale: ja-JP
Module Name: PSWinUtil
ms.date: 01/01/2027
PlatyPS schema version: 2024-05-01
title: Test-WUArchive
---

# Test-WUArchive

## SYNOPSIS

アーカイブファイルの整合性をテストする。

## SYNTAX

### __AllParameterSets

```
Test-WUArchive [-LiteralPath] <string> [<CommonParameters>]
```

## DESCRIPTION

アーカイブファイルの整合性をテストする。

## EXAMPLES

### 例 1

```powershell
Test-WUArchive -LiteralPath '.\backup.zip'
```

アーカイブファイルの整合性をテストする。

## PARAMETERS

### -LiteralPath

ワイルドカードを展開しないファイルシステムのパスを指定する。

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

### CommonParameters

このコマンドレットは、共通パラメーター -Debug、-ErrorAction、-ErrorVariable、-InformationAction、-InformationVariable、-OutBuffer、-OutVariable、-PipelineVariable、-ProgressAction、-Verbose、-WarningAction 及び -WarningVariable をサポートする。詳細は、[about_CommonParameters](https://go.microsoft.com/fwlink/?LinkID=113216) に記載している。

## INPUTS

## OUTPUTS

### System.Boolean

## NOTES

## RELATED LINKS
