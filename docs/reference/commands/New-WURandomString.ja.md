---
document type: cmdlet
external help file: PSWinUtil-help.xml
HelpUri: ''
Locale: ja-JP
Module Name: PSWinUtil
ms.date: 01/01/2027
PlatyPS schema version: 2024-05-01
title: New-WURandomString
---

# New-WURandomString

## SYNOPSIS

暗号論的に安全な乱数で文字列を作成する。

## SYNTAX

### __AllParameterSets

```
New-WURandomString [-Length] <int> [<CommonParameters>]
```

## DESCRIPTION

英大文字、英小文字及び数字から文字列を作成する。選択の偏りを避けるために、RandomNumberGenerator を棄却サンプリングと共に使う。

## EXAMPLES

### 例 1

```powershell
New-WURandomString -Length 32
```

英字及び数字だけを含む 32 文字の文字列を返す。

### 例 2

```powershell
New-WURandomString -Length 0
```

Length は 1 以上である必要があるので、パラメーターの検証エラーを報告する。

## PARAMETERS

### -Length

作成する文字数を指定する。

```yaml
Type: System.Int32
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

### System.String

## NOTES

## RELATED LINKS
