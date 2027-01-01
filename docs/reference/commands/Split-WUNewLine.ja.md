---
document type: cmdlet
external help file: PSWinUtil-help.xml
HelpUri: ''
Locale: ja-JP
Module Name: PSWinUtil
ms.date: 01/01/2027
PlatyPS schema version: 2024-05-01
title: Split-WUNewLine
---

# Split-WUNewLine

## SYNOPSIS

LF 又は CRLF の改行で、テキストを行に分割する。

## SYNTAX

### __AllParameterSets

```
Split-WUNewLine [-InputObject] <string> [<CommonParameters>]
```

## DESCRIPTION

パイプライン又は InputObject からテキストを受け取り、行ごとに一つの文字列を書き出す。最後の空行を含め、空行は保持する。

## EXAMPLES

### 例 1

```powershell
$result.StandardOutput | Split-WUNewLine
```

取得したコマンドの出力を行に分割する。

## PARAMETERS

### -InputObject

行に分割するテキストを指定する。

```yaml
Type: System.String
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

### CommonParameters

このコマンドレットは、共通パラメーター -Debug、-ErrorAction、-ErrorVariable、-InformationAction、-InformationVariable、-OutBuffer、-OutVariable、-PipelineVariable、-ProgressAction、-Verbose、-WarningAction 及び -WarningVariable をサポートする。詳細は、[about_CommonParameters](https://go.microsoft.com/fwlink/?LinkID=113216) に記載している。

## INPUTS

### System.String

## OUTPUTS

### System.String

## NOTES

## RELATED LINKS
