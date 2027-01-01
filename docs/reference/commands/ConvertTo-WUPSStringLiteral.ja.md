---
document type: cmdlet
external help file: PSWinUtil-help.xml
HelpUri: ''
Locale: ja-JP
Module Name: PSWinUtil
ms.date: 01/01/2027
PlatyPS schema version: 2024-05-01
title: ConvertTo-WUPSStringLiteral
---

# ConvertTo-WUPSStringLiteral

## SYNOPSIS

文字列を PowerShell の文字列リテラルに変換する。

## SYNTAX

### __AllParameterSets

```
ConvertTo-WUPSStringLiteral [-InputObject] <string[]> [-QuoteType <string>] [<CommonParameters>]
```

## DESCRIPTION

指定した引用符の種類を使って、文字列を PowerShell の文字列リテラルに変換する。既定の引用符の種類は Single である。

## EXAMPLES

### 例 1

```powershell
ConvertTo-WUPSStringLiteral -InputObject "don't"
```

単一引用符で囲んだ PowerShell の文字列リテラルを返す。

### 例 2

```powershell
ConvertTo-WUPSStringLiteral -InputObject '$HOME' -QuoteType Double
```

元の文字列の値を保ったまま、二重引用符で囲んだ PowerShell の文字列リテラルを返す。

### 例 3

```powershell
'first', '', 'third' | ConvertTo-WUPSStringLiteral
```

パイプラインから受け取った各文字列を変換する。

## PARAMETERS

### -InputObject

変換する一つ以上の文字列を指定する。

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 0
  IsRequired: true
  ValueFromPipeline: true
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -QuoteType

文字列リテラルに使う引用符の種類を指定する。有効な値は Single 及び Double である。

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

### CommonParameters

このコマンドレットは、共通パラメーター -Debug、-ErrorAction、-ErrorVariable、-InformationAction、-InformationVariable、-OutBuffer、-OutVariable、-PipelineVariable、-ProgressAction、-Verbose、-WarningAction 及び -WarningVariable をサポートする。詳細は、[about_CommonParameters](https://go.microsoft.com/fwlink/?LinkID=113216) に記載している。

## INPUTS

### System.String

## OUTPUTS

### System.String

## NOTES

## RELATED LINKS
